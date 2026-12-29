//
//  CopyDecodable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

/// Content that decodes as a copy of other content, one property at a time.
///
/// The content takes each property it leaves out from its parent, before it makes its changes, and then those of its
/// templates. ``Creature`` has more to its copies, with variables in their text, and decodes them itself.
protocol CopyDecodable: CopyResolvable {
    /// Coding keys of the content.
    associatedtype CodingKeys: CaseIterable, CodingKey, Hashable

    /// Content this was copied from, or `nil` when it is not a copy.
    var copyOf: Identifier? { get set }

    /// Decodes what content writes for itself.
    ///
    /// Content that can't be made without some of its properties takes those that a copy leaves out from the parent
    /// here. It takes the rest with ``inherit(_:from:)``.
    ///
    /// - Parameters:
    ///   - decoder: Decoder for the content.
    ///   - parent: Content that a copy starts from, or `nil` when the content is not a copy.
    /// - Throws: `DecodingError` when the data is not valid.
    init(from decoder: any Decoder, startingFrom parent: Self?) throws

    /// Makes the changes of a template.
    /// - Parameter template: Template to apply.
    /// - Throws: ``CopyError`` when a change can't be made.
    mutating func apply(_ template: Template) throws(CopyError)

    /// Makes the changes to one property.
    /// - Parameters:
    ///   - key: Key of the property.
    ///   - container: Container that holds the changes, under the key of the property that each is for.
    /// - Throws: `DecodingError` when the changes aren't valid or the property has none, and ``CopyError`` when a
    ///   change can't be made.
    mutating func change(_ key: CodingKeys, from container: KeyedDecodingContainer<CodingKeys>) throws

    /// Takes the value of a key that a copy leaves out from the content it copies.
    /// - Parameters:
    ///   - key: Key that the copy leaves out.
    ///   - parent: Content that the copy starts from.
    mutating func inherit(_ key: CodingKeys, from parent: Self)
}

extension CopyDecodable where Template == Never {
    /// Makes no changes, because there are no templates.
    mutating func apply(_: Never) {}
}

extension CopyDecodable {
    /// Decodes what content writes for itself.
    /// - Parameters:
    ///   - decoder: Decoder for the content.
    ///   - parent: Content that a copy starts from, which isn't needed when nothing the content must have is missing.
    /// - Throws: `DecodingError` when the data is not valid.
    init(from decoder: any Decoder, startingFrom _: Self?) throws {
        try self.init(from: decoder)
    }

    /// Decodes a copy of other content.
    /// - Parameters:
    ///   - decoder: Decoder for the content.
    ///   - parent: Content that the copy starts from.
    ///   - templates: Templates by identity, which include every one that the copy applies.
    /// - Throws: `DecodingError` when the data is not valid, or a change can't be made.
    init(from decoder: any Decoder, copying parent: Self, templates: [UID: Template]) throws {
        // {"name": "Dagger of Doom", "source": "HB", "_copy": {"name": "Dagger", "source": "PHB", "_mod": {...}}}
        let container = try decoder.container(keyedBy: DynamicCodingKey.self)
        let key = DynamicCodingKey("_copy")
        let copy = try container.decode(Copy<Self>.self, forKey: key)
        try self.init(
            from: decoder,
            copying: parent,
            preserving: copy.preserve,
            changes: container.nestedContainer(keyedBy: Copy<Self>.CodingKeys.self, forKey: key),
            applying: copy.templates.compactMap { templates[$0] },
        )
        copyOf = parent.identifier
    }

    /// Decodes content that takes what it leaves out from other content, then makes changes to it.
    /// - Parameters:
    ///   - decoder: Decoder for the content.
    ///   - parent: Content that it starts from.
    ///   - preserve: Properties of `PreservableProperty` that it takes from its parent.
    ///   - copyContainer: Container of the instructions for copying the parent, which holds the changes.
    ///   - templates: Templates to apply after its own changes, in order.
    /// - Throws: `DecodingError` when the data is not valid, or a change can't be made.
    init(
        from decoder: any Decoder,
        copying parent: Self,
        preserving preserve: Set<PreservableProperty>,
        changes copyContainer: KeyedDecodingContainer<Copy<Self>.CodingKeys>,
        applying templates: [Template],
    ) throws {
        // {"mode": "appendArr", ...} under the key of each property to change, or "remove" to take it away:
        // {"weight": "remove", "entries": {"mode": "appendArr", "items": [...]}}
        let changesContainer: KeyedDecodingContainer<CodingKeys>?
        let removed: Set<CodingKeys>
        if copyContainer.contains(.change) {
            // Changes to properties that the content doesn't have would otherwise be lost.
            let namesContainer = try copyContainer.nestedContainer(keyedBy: DynamicCodingKey.self, forKey: .change)
            for name in namesContainer.allKeys where CodingKeys(stringValue: name.stringValue) == nil {
                throw DecodingError.dataCorruptedError(
                    forKey: name,
                    in: namesContainer,
                    debugDescription: "Change to unknown property: \(name.stringValue)",
                )
            }

            let container = try copyContainer.nestedContainer(keyedBy: CodingKeys.self, forKey: .change)
            changesContainer = container
            removed = Set(container.allKeys.filter { (try? container.decode(String.self, forKey: $0)) == "remove" })
        } else {
            changesContainer = nil
            removed = []
        }

        // Take what the content leaves out, unless it describes the parent's printing or the content removes it.
        try self.init(from: decoder, startingFrom: parent)
        let container = try decoder.container(keyedBy: CodingKeys.self)
        for key in CodingKeys.allCases where !container.contains(key) && !removed.contains(key) {
            if let property = PreservableProperty(rawValue: key.stringValue), !preserve.contains(property) {
                continue
            }
            inherit(key, from: parent)
        }

        // Then make the changes.
        do {
            if let changesContainer {
                for key in CodingKeys.allCases where changesContainer.contains(key) && !removed.contains(key) {
                    try change(key, from: changesContainer)
                }
            }
            for template in templates {
                try apply(template)
            }
        } catch let error as CopyError {
            throw DecodingError.dataCorrupted(DecodingError.Context(
                codingPath: copyContainer.codingPath,
                debugDescription: "Cannot make change: \(error)",
            ))
        }
    }
}

extension CopyDecodable {
    /// Takes one part of a value from the content that a copy starts from.
    ///
    /// A value may be coded with several keys, of which the copy may have some of its own.
    ///
    /// - Parameters:
    ///   - part: Part of the value to take.
    ///   - property: Property that holds the value.
    ///   - parent: Content that the copy starts from.
    ///   - empty: Value with no parts, for a copy that has none of its own.
    mutating func inherit<Value: Equatable>(
        _ part: WritableKeyPath<Value, some Any>,
        of property: WritableKeyPath<Self, Value?>,
        from parent: Self,
        empty: Value,
    ) {
        guard let parentValue = parent[keyPath: property] else { return }

        var value = self[keyPath: property] ?? empty
        value[keyPath: part] = parentValue[keyPath: part]
        self[keyPath: property] = value != empty ? value : nil
    }
}

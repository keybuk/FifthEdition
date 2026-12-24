//
//  CopyDecodable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

/// Content that decodes as a copy of other content.
///
/// A container decodes an array of these with ``decodeCopies(_:forKey:configuration:)``, which finds the parent of each
/// copy, and has the content take the properties it leaves out from the parent before it makes its changes, and then
/// those of its templates. ``Creature`` has more to its copies, with variables in their text, and decodes them itself.
protocol CopyDecodable: CopyableContent, Decodable, PublishedContent, Sendable {
    /// Coding keys of the content.
    associatedtype CodingKeys: CaseIterable, CodingKey, Hashable

    /// Content this was copied from, or `nil` when it is not a copy.
    var copyOf: UID? { get set }

    /// Makes the changes of a template.
    /// - Parameter template: Template to apply.
    /// - Throws: ``CopyError`` when a change can't be made.
    mutating func apply(_ template: Template) throws(CopyError)

    /// Decodes only the identifier of the content.
    /// - Parameter decoder: Decoder to read data from.
    /// - Returns: The identifier.
    /// - Throws: `DecodingError` when the name or the source is missing.
    static func decodeUID(from decoder: any Decoder) throws -> UID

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
        let changesContainer: KeyedDecodingContainer<CodingKeys>? = if copyContainer.contains(.change) {
            try copyContainer.nestedContainer(keyedBy: CodingKeys.self, forKey: .change)
        } else {
            nil
        }

        // Changes to properties that the content doesn't have would otherwise be lost.
        if copyContainer.contains(.change) {
            let namesContainer = try copyContainer.nestedContainer(keyedBy: DynamicCodingKey.self, forKey: .change)
            for name in namesContainer.allKeys where CodingKeys(stringValue: name.stringValue) == nil {
                throw DecodingError.dataCorruptedError(
                    forKey: name,
                    in: namesContainer,
                    debugDescription: "Change to unknown property: \(name.stringValue)",
                )
            }
        }

        let removed = changesContainer?.allKeys.filter { key in
            (try? changesContainer?.decode(String.self, forKey: key)) == "remove"
        } ?? []

        // Take what the content leaves out, unless it describes the parent's printing or the content removes it.
        try self.init(from: decoder)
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

    /// Decodes only the identifier of the content.
    /// - Parameter decoder: Decoder to read data from.
    /// - Returns: The identifier.
    /// - Throws: `DecodingError` when the name or the source is missing.
    static func decodeUID(from decoder: any Decoder) throws -> UID {
        // {"name": "Dagger of Doom", "source": "HB"}
        let container = try decoder.container(keyedBy: DynamicCodingKey.self)
        return try UID(
            container.decode(String.self, forKey: DynamicCodingKey("name")),
            source: container.decode(String.self, forKey: DynamicCodingKey("source")),
        )
    }
}

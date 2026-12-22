//
//  Creature+Versions.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Foundation

extension Creature {
    /// Version of a creature, read only as far as the decoder that holds it.
    ///
    /// A version states what differs from the creature it is a version of, with the changes and preserved properties
    /// of a ``Copy``. An abstract version makes one version for each of its implementations, with each `{{variable}}`
    /// in its name and in the items its changes add filled from the implementation's values.
    struct VersionElement {
        /// Decoder for the version, or for the abstract version that it implements.
        var decoder: any Decoder

        /// Values of the `{{variable}}` placeholders of an abstract version.
        var variables: [String: String]

        /// Returns the text with each `{{variable}}` placeholder filled.
        /// - Parameter text: Text that may hold placeholders.
        /// - Returns: The filled text.
        func filling(_ text: String) -> String {
            variables.reduce(text) { $0.replacing("{{\($1.key)}}", with: $1.value) }
        }

        /// Returns the identity of the version.
        /// - Parameter source: Source of the creature, for a version that states none.
        /// - Returns: The identity.
        /// - Throws: `DecodingError` when the version has no name.
        func uid(in source: String) throws -> UID {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            return try UID(filling(container.decode(String.self, forKey: .name)),
                           source: container.decodeIfPresent(String.self, forKey: .source) ?? source)
        }
    }
}

extension Creature {
    /// Coding keys of an abstract version.
    enum VersionCodingKeys: String, CodingKey {
        case abstract = "_abstract"
        case implementations = "_implementations"
    }
}

extension Creature {
    /// Reads the versions of a creature.
    /// - Parameter container: Container of the creature.
    /// - Returns: The versions, in order, with one for each implementation of an abstract version.
    /// - Throws: `DecodingError` when a version is not valid.
    static func decodeVersions(from container: KeyedDecodingContainer<CodingKeys>) throws -> [VersionElement] {
        // Each item of _versions is a creature with the _mod and _preserve of a copy, or an abstract version:
        // {"_abstract": {...}, "_implementations": [{"_variables": {...}}]}.
        guard container.contains(.versions) else {
            return []
        }

        var versionsContainer = try container.nestedUnkeyedContainer(forKey: .versions)
        var elements: [VersionElement] = []
        while !versionsContainer.isAtEnd {
            let decoder = try versionsContainer.superDecoder()
            let versionContainer = try decoder.container(keyedBy: VersionCodingKeys.self)
            if versionContainer.contains(.abstract) {
                let abstractDecoder = try versionContainer.superDecoder(forKey: .abstract)
                for implementation in try versionContainer.decode([Implementation].self, forKey: .implementations) {
                    elements.append(VersionElement(decoder: abstractDecoder, variables: implementation.variables))
                }
            } else {
                elements.append(VersionElement(decoder: decoder, variables: [:]))
            }
        }
        return elements
    }

    /// Decodes the versions of a creature, each as a version of this creature.
    ///
    /// ``Bestiary`` calls this once the creature is complete, after its own copy, templates and changes.
    ///
    /// - Parameter decoder: Decoder of the creature.
    /// - Returns: The versions, in order.
    /// - Throws: `DecodingError` when a version is not valid, or it can't make a change.
    func decodeVersions(from decoder: any Decoder) throws -> [Creature] {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        return try Self.decodeVersions(from: container).map { try Creature(from: $0, versionOf: self) }
    }

    /// Decodes a version of a creature.
    ///
    /// The version takes each property it leaves out from `parent`, including every property of
    /// ``PreservableProperty`` unless it preserves only some, then makes its changes. It takes none of the parent's
    /// versions, token or fluff flags, nor the other sources that are its own source.
    ///
    /// - Parameters:
    ///   - element: Version to decode.
    ///   - parent: Creature that the version is a version of.
    /// - Throws: `DecodingError` when the data is not valid, the version applies templates, or it can't make a change.
    init(from element: VersionElement, versionOf parent: Creature) throws {
        try self.init(from: element.decoder)
        name = element.filling(name)

        // A version's _mod, _preserve and _templates are those of a copy, written beside its other keys.
        let container = try element.decoder.container(keyedBy: CodingKeys.self)
        let copyContainer = try element.decoder.container(keyedBy: Copy<Creature>.CodingKeys.self)
        let copy = try Copy<Creature>(from: element.decoder)
        guard copy.templates.isEmpty else {
            throw DecodingError.dataCorruptedError(forKey: .templates,
                                                   in: copyContainer,
                                                   debugDescription: "Version cannot apply templates")
        }

        let preserve = copyContainer.contains(.preserve) ? copy.preserve : Set(PreservableProperty.allCases)
        var base = parent.copy(name: name, source: source, preserving: preserve, replacing: [])
        base.versions = []
        base.hasToken = false
        base.hasFluff = false
        base.hasFluffImages = false
        base.otherSources = base.otherSources.filter { $0.source != source }
        base.additionalSources = base.additionalSources.filter { $0.source != source }
        base.referenceSources = base.referenceSources.filter { $0 != source }
        for key in CodingKeys.allCases where !container.contains(key) {
            inherit(key, from: base)
        }
        versionOf = parent.uid

        // Then makes its changes, with the placeholders in the items they add filled.
        var change = try copyContainer.decodeIfPresent(Change.self, forKey: .change) ?? Change()
        do {
            for (variable, value) in element.variables {
                let pattern = try Pattern("\\{\\{" + NSRegularExpression.escapedPattern(for: variable) + "\\}\\}")
                change = try change.applying(.replace(Replacement(pattern, replacement: value),
                                                      in: Set(TextProperty.allCases)))
            }
            try apply(change)
        } catch {
            throw DecodingError.dataCorruptedError(forKey: .change,
                                                   in: copyContainer,
                                                   debugDescription: "Cannot make change: \(error)")
        }
    }
}

/// Implementation of an abstract version.
private struct Implementation: Decodable {
    /// Coding keys of an implementation.
    enum CodingKeys: String, CodingKey {
        case variables = "_variables"
    }

    /// Values of the `{{variable}}` placeholders of the abstract version.
    var variables: [String: String]

    init(from decoder: any Decoder) throws {
        // Only variables are supported, not keys that the implementation sets.
        let dynamicContainer = try decoder.container(keyedBy: DynamicCodingKey.self)
        for key in dynamicContainer.allKeys where CodingKeys(stringValue: key.stringValue) == nil {
            throw DecodingError.dataCorruptedError(forKey: key,
                                                   in: dynamicContainer,
                                                   debugDescription: "Unknown implementation key: \(key.stringValue)")
        }

        let container = try decoder.container(keyedBy: CodingKeys.self)
        variables = try container.decode([String: String].self, forKey: .variables)
    }
}

extension Creature {
    /// Makes the stat blocks of the creature's variants that have a ``Variant/version``.
    ///
    /// Each is a version of the complete creature, named for the variant's version or the variant, without its
    /// versions, variants, token or fluff flags, nor the other sources that are its own source. The variant is added
    /// to it as the version says: whole, as one item named after the variant, or as one item for each named entry
    /// that has entries of its own. ``Bestiary`` adds these after the creature's other ``versions``.
    ///
    /// - Returns: The stat blocks, in the order of the variants.
    /// - Throws: ``CopyError`` when a variant can't be added.
    func variantVersions() throws(CopyError) -> [Creature] {
        // 5etools also makes these after the versions in _versions.
        var versions: [Creature] = []
        for variant in variants {
            guard let version = variant.version else {
                continue
            }

            var creature = self
            creature.name = version.name ?? variant.name
            creature.source = version.source ?? variant.source ?? source
            creature.copyOf = nil
            creature.versionOf = uid
            creature.versions = []
            creature.variants = []
            creature.hasToken = false
            creature.hasFluff = false
            creature.hasFluffImages = false
            creature.otherSources = otherSources.filter { $0.source != creature.source }
            creature.additionalSources = additionalSources.filter { $0.source != creature.source }
            creature.referenceSources = referenceSources.filter { $0 != creature.source }

            // The variant becomes one item, or each named entry with entries of its own becomes one.
            let items: [(name: String, entries: [Entry])] = switch version.adds {
            case .variant:
                [(variant.name, variant.entries)]
            case .namedEntries:
                variant.entries.compactMap { entry in
                    if case let .entries(entries) = entry, let name = entries.name, !entries.entries.isEmpty {
                        (name, entries.entries)
                    } else {
                        nil
                    }
                }
            }

            let change = switch version.adds {
            case .namedEntries(.action), .variant(.action):
                Change(action: [.append(items.map { Action($0.name, entries: $0.entries) })])
            case .namedEntries(.bonus), .variant(.bonus):
                Change(bonus: [.append(items.map { Action($0.name, entries: $0.entries) })])
            case .namedEntries(.trait), .variant(.trait):
                Change(trait: [.append(items.map { Trait($0.name, entries: $0.entries) })])
            }
            try creature.apply(change)
            versions.append(creature)
        }
        return versions
    }
}

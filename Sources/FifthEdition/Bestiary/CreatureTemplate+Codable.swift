//
//  CreatureTemplate+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Foundation

extension CreatureTemplate {
    enum CodingKeys: String, CaseIterable, CodingKey {
        case name
        case alias
        case source
        case page
        case ref
        case crMin
        case crMax
        case prerequisite
        case apply
        case copy = "_copy"

        /// Added by FifthEdition, and not part of the schema.
        case edition = "_edition"
    }

    enum ApplyCodingKeys: String, CodingKey {
        case replacements = "_root"
        case changes = "_mod"
    }
}

extension CreatureTemplate: Codable {
    /// Decodes a template, leaving the properties that a copy leaves out empty.
    ///
    /// ``CreatureTemplates`` decodes a copy with its parent.
    ///
    /// - Parameter decoder: Decoder to read data from.
    /// - Throws: `DecodingError` when the data is not valid.
    public init(from decoder: any Decoder) throws {
        try self.init(from: decoder, parent: nil)
    }

    public func encode(to encoder: any Encoder) throws {
        // A copy is encoded complete, without its parent.
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encodeIfPresent(!alias.isEmpty ? alias.sorted() : nil, forKey: .alias)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)

        // ref is a single {@race} or {@spell} tag.
        if let origin {
            guard case let .content(entity, name, source) = origin, let tag = entity.markupTag else {
                let context = EncodingError.Context(codingPath: container.codingPath + [CodingKeys.ref],
                                                    debugDescription: "Origin is not a reference to content")
                throw EncodingError.invalidValue(origin, context)
            }
            let ref = if let source { "{@\(tag) \(name)|\(source)}" } else { "{@\(tag) \(name)}" }
            try container.encode(ref, forKey: .ref)
        }

        // crMin and crMax bound the challenge rating of the prerequisite, each left out at its limit unless both are.
        var prerequisite = prerequisite
        if let challengeRating = prerequisite.challengeRating {
            if challengeRating.lowerBound != .cr(0) || challengeRating.upperBound == .cr(30) {
                try container.encode(challengeRating.lowerBound, forKey: .crMin)
            }
            if challengeRating.upperBound != .cr(30) {
                try container.encode(challengeRating.upperBound, forKey: .crMax)
            }
            prerequisite.challengeRating = nil
        }
        try container.encodeIfPresent(prerequisite != Prerequisite() ? prerequisite : nil, forKey: .prerequisite)

        // apply holds the replacements in _root and the changes in _mod.
        var applyContainer = container.nestedContainer(keyedBy: ApplyCodingKeys.self, forKey: .apply)
        try applyContainer.encodeIfPresent(replacements != Replacements() ? replacements : nil, forKey: .replacements)
        try applyContainer.encodeIfPresent(changes != Creature.Change() ? changes : nil, forKey: .changes)
        try container.encodeIfPresent(_edition, forKey: .edition)
    }
}

extension CreatureTemplate {
    /// Decodes a template, as a copy of a parent when the data describes a ``Copy``.
    ///
    /// The copy takes each property it leaves out from the parent, except the properties of ``PreservableProperty``
    /// that ``Copy/preserve`` doesn't hold. Its changes may only set the type that the template replaces.
    ///
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - parent: Template that a copy starts from, or `nil` to decode only the properties the data states.
    /// - Throws: `DecodingError` when the data is not valid, or `parent` is not the template that the copy names.
    init(from decoder: any Decoder, parent: CreatureTemplate?) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        alias = try container.decodeIfPresent(Set<String>.self, forKey: .alias) ?? []
        source = try container.decode(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)

        // ref is a single {@race} or {@spell} tag.
        if let ref = try container.decodeIfPresent(String.self, forKey: .ref) {
            let markup: AttributedString
            do {
                markup = try AttributedString(markup: ref, locale: Locale(identifier: "en_US_POSIX"))
            } catch {
                throw DecodingError.dataCorruptedError(forKey: .ref,
                                                       in: container,
                                                       debugDescription: "Cannot parse markup: \(error)")
            }
            let references = markup.runs[AttributeScopes.FifthEditionAttributes.ReferenceAttribute.self]
                .map { reference, _ in reference }
            guard references.count == 1, case .content = references[0] else {
                throw DecodingError.dataCorruptedError(forKey: .ref,
                                                       in: container,
                                                       debugDescription: "Not a single reference: \(ref)")
            }
            origin = references[0]
        }

        // crMin and crMax are folded into the prerequisite.
        prerequisite = try container.decodeIfPresent(Prerequisite.self, forKey: .prerequisite) ?? Prerequisite()
        let crMin = try container.decodeIfPresent(ChallengeRating.self, forKey: .crMin)
        let crMax = try container.decodeIfPresent(ChallengeRating.self, forKey: .crMax)
        if crMin != nil || crMax != nil {
            prerequisite.challengeRating = (crMin ?? .cr(0))...(crMax ?? .cr(30))
        }

        // apply holds the replacements in _root and the changes in _mod.
        if container.contains(.apply) {
            let applyContainer = try container.nestedContainer(keyedBy: ApplyCodingKeys.self, forKey: .apply)
            replacements = try applyContainer.decodeIfPresent(Replacements.self, forKey: .replacements)
                ?? Replacements()
            changes = try applyContainer.decodeIfPresent(Creature.Change.self, forKey: .changes) ?? Creature.Change()
        }

        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)

        // A copy takes each key it leaves out from its parent.
        if let parent, let copy = try container.decodeIfPresent(Copy<CreatureTemplate>.self, forKey: .copy) {
            guard parent.uid == copy.identifier else {
                throw DecodingError.dataCorruptedError(forKey: .copy,
                                                       in: container,
                                                       debugDescription: "Parent \(parent.uid.string) is not \(copy.identifier.string)")
            }
            guard copy.templates.isEmpty else {
                throw DecodingError.dataCorruptedError(forKey: .copy,
                                                       in: container,
                                                       debugDescription: "Copy of a template cannot apply templates")
            }

            for key in CodingKeys.allCases where !container.contains(key) {
                inherit(key, from: parent, preserving: copy.preserve, in: container)
            }

            // Then sets the type it replaces, the only change a copy of a template makes.
            let copyContainer = try container.nestedContainer(keyedBy: Copy<CreatureTemplate>.CodingKeys.self,
                                                              forKey: .copy)
            if copyContainer.contains(.change) {
                let changeContainer = try copyContainer.nestedContainer(keyedBy: DynamicCodingKey.self, forKey: .change)
                for key in changeContainer.allKeys {
                    guard key.stringValue == "_" else {
                        throw DecodingError.dataCorruptedError(forKey: key,
                                                               in: changeContainer,
                                                               debugDescription: "Unknown change: \(key.stringValue)")
                    }
                    for setProperty in try changeContainer.decode(OneOrMany<SetProperty>.self, forKey: key).values {
                        replacements.type = setProperty.value
                    }
                }
            }
        }
    }
}

private extension CreatureTemplate {
    /// Change that sets the type a template replaces.
    struct SetProperty: Decodable {
        /// Coding keys of the change.
        enum CodingKeys: String, CodingKey {
            case mode
            case prop
            case value
        }

        /// Type that the template replaces.
        var value: CreatureTypes

        init(from decoder: any Decoder) throws {
            // {"mode": "setProp", "prop": "apply._root.type", "value": {"type": "humanoid", ...}}; any other mode or
            // property throws.
            let container = try decoder.container(keyedBy: CodingKeys.self)
            let mode = try container.decode(String.self, forKey: .mode)
            guard mode == "setProp" else {
                throw DecodingError.dataCorruptedError(forKey: .mode,
                                                       in: container,
                                                       debugDescription: "Unknown change: \(mode)")
            }
            let prop = try container.decode(String.self, forKey: .prop)
            guard prop == "apply._root.type" else {
                throw DecodingError.dataCorruptedError(forKey: .prop,
                                                       in: container,
                                                       debugDescription: "Unknown property: \(prop)")
            }
            value = try container.decode(CreatureTypes.self, forKey: .value)
        }
    }

    /// Values that may be coded as a single value when there is only one.
    struct OneOrMany<Value: Decodable>: Decodable {
        /// Values, in order.
        var values: [Value]

        init(from decoder: any Decoder) throws {
            values = if (try? decoder.unkeyedContainer()) != nil {
                try [Value](from: decoder)
            } else {
                try [Value(from: decoder)]
            }
        }
    }

    /// Takes the value of a key that a copy leaves out from the template it copies.
    ///
    /// - Parameters:
    ///   - key: Key that the copy leaves out.
    ///   - parent: Template that the copy starts from.
    ///   - preserve: Properties the copy takes from its parent, which it otherwise leaves out.
    ///   - container: Container of the copy, to tell which of `crMin` and `crMax` it states.
    mutating func inherit(
        _ key: CodingKeys,
        from parent: CreatureTemplate,
        preserving preserve: Set<PreservableProperty>,
        in container: KeyedDecodingContainer<CodingKeys>,
    ) {
        switch key {
        // Identity is always stated by the copy.
        case .name, .source, .copy, .edition:
            break
        case .alias: alias = parent.alias
        case .page where preserve.contains(.page): page = parent.page
        case .page: break
        case .ref: origin = parent.origin
        case .crMin, .crMax:
            // Challenge ratings are one range, taken only when the copy states neither bound.
            if !container.contains(.crMin), !container.contains(.crMax) {
                prerequisite.challengeRating = parent.prerequisite.challengeRating
            }
        case .prerequisite:
            let challengeRating = prerequisite.challengeRating
            prerequisite = parent.prerequisite
            prerequisite.challengeRating = challengeRating
        case .apply:
            replacements = parent.replacements
            changes = parent.changes
        }
    }
}

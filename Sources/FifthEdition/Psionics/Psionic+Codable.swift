//
//  Psionic+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

extension Psionic: Codable {
    enum CodingKeys: String, CaseIterable, CodingKey {
        case name
        case source
        case page
        case type
        case focus
        case order
        case modes
        case entries
        // TODO: brew foundrySystem, foundryActivities, foundryFlags, foundryEffects, foundryImg, foundryAdvice.
        // TODO: brew _foundryMerge.
        case copy = "_copy"
    }

    public init(from decoder: any Decoder) throws {
        try self.init(from: decoder, startingFrom: nil)
    }

    /// Decodes what a psionic writes for itself.
    /// - Parameters:
    ///   - decoder: Decoder for the psionic.
    ///   - parent: Psionic that a copy starts from, or `nil` when the psionic is not a copy. The copy takes the type,
    ///     which every psionic must have, from it.
    /// - Throws: `DecodingError` when the data is not valid.
    init(from decoder: any Decoder, startingFrom parent: Self?) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        source = try container.decode(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        type = try container.decodeIfPresent(PsionicType.self, forKey: .type, configuration: .tag)
            ?? parent?.type
            ?? container.decode(PsionicType.self, forKey: .type, configuration: .tag)
        focus = try container.decodeIfPresent(String.self, forKey: .focus)
        order = try container.decodeIfPresent(Order.self, forKey: .order)
        modes = try container.decodeIfPresent([Mode].self, forKey: .modes) ?? []
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encode(type, forKey: .type, configuration: .tag)
        try container.encodeIfPresent(focus, forKey: .focus)
        try container.encodeIfPresent(order, forKey: .order)
        try container.encodeIfPresent(!modes.isEmpty ? modes : nil, forKey: .modes)
        try container.encodeIfPresent(!entries.isEmpty ? entries : nil, forKey: .entries)
    }
}

public extension Psionic.PsionicType {
    init(from decoder: any Decoder, configuration _: TagCodingConfiguration) throws {
        let container = try decoder.singleValueContainer()
        self = try Self(tag: container.decode(String.self))
    }

    func encode(to encoder: any Encoder, configuration _: TagCodingConfiguration) throws {
        var container = encoder.singleValueContainer()
        try container.encode(tag)
    }
}

extension Psionic.PsionicType {
    /// Initialize from the tag of a type.
    ///
    /// Homebrew has types of its own, which are known only by their tag.
    /// - Parameter tag: Tag from the data.
    init(tag: String) {
        self = Self.value(for: tag) ?? Self(rawValue: tag)
    }

    /// Tag of the type.
    var tag: String {
        Self.tag(for: self) ?? rawValue
    }
}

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

        /// Added by FifthEdition, and not part of the schema.
        case copyOf = "_copyOf"
        case edition = "_edition"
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
        copyOf = try container.decodeIfPresent(UID.self, forKey: .copyOf)
        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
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
        try container.encodeIfPresent(copyOf, forKey: .copyOf, configuration: .object)
        try container.encodeIfPresent(_edition, forKey: .edition)
    }
}

//
//  Action+Rules+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import Foundation

extension Action.Rules: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case entries
        case source
        case page
        case reprintedAs
        case optionalRule = "fromVariant"
        case time
        case seeAlso = "seeAlsoAction"
        case srd
        case srd52
        case basicRules
        case basicRules2024

        /// Added by FifthEdition, and not part of the schema.
        case edition = "_edition"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        entries = try container.decode([Entry].self, forKey: .entries)
        source = try container.decode(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs) ?? []

        // A rule with no source is from the 2014 Dungeon Master's Guide, as 5etools assumes for rules.
        optionalRule = try container.decodeIfPresent(
            UID.self,
            forKey: .optionalRule,
            configuration: .defaultSource("DMG"),
        )

        time = try container.decodeIfPresent(Set<ActivationTime>.self, forKey: .time) ?? []

        // An action with no source is from the 2014 Player's Handbook, as 5etools assumes for actions.
        seeAlso = try container.decodeIfPresent(
            [UID].self,
            forKey: .seeAlso,
            configuration: .defaultSource("PHB"),
        ) ?? []

        srd = try container.decodeIfPresent(Reference.self, forKey: .srd)
        srd52 = try container.decodeIfPresent(Reference.self, forKey: .srd52)
        basicRules = try container.decodeIfPresent(Reference.self, forKey: .basicRules)
        basicRules2024 = try container.decodeIfPresent(Reference.self, forKey: .basicRules2024)
        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(entries, forKey: .entries)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(!reprintedAs.isEmpty ? reprintedAs : nil, forKey: .reprintedAs)
        try container.encodeIfPresent(optionalRule, forKey: .optionalRule)
        try container.encodeIfPresent(!time.isEmpty ? time.sorted() : nil, forKey: .time)
        try container.encodeIfPresent(!seeAlso.isEmpty ? seeAlso : nil, forKey: .seeAlso)
        try container.encodeIfPresent(srd, forKey: .srd)
        try container.encodeIfPresent(srd52, forKey: .srd52)
        try container.encodeIfPresent(basicRules, forKey: .basicRules)
        try container.encodeIfPresent(basicRules2024, forKey: .basicRules2024)
        try container.encodeIfPresent(_edition, forKey: .edition)
    }
}

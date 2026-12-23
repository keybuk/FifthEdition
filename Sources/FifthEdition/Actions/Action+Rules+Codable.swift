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
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        entries = try container.decode([Entry].self, forKey: .entries)
        source = try container.decode(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs) ?? []

        // A rule with no source is from the 2014 Dungeon Master's Guide, as 5etools assumes for rules.
        if let string = try container.decodeIfPresent(String.self, forKey: .optionalRule) {
            optionalRule = UID(string: string) ?? UID(string, source: "DMG")
        } else {
            optionalRule = nil
        }

        time = try container.decodeIfPresent(Set<ActivationTime>.self, forKey: .time) ?? []

        // An action with no source is from the 2014 Player's Handbook, as 5etools assumes for actions.
        seeAlso = try (container.decodeIfPresent([String].self, forKey: .seeAlso) ?? []).map { string in
            UID(string: string) ?? UID(string, source: "PHB")
        }

        srd = try container.decodeIfPresent(Reference.self, forKey: .srd)
        srd52 = try container.decodeIfPresent(Reference.self, forKey: .srd52)
        basicRules = try container.decodeIfPresent(Reference.self, forKey: .basicRules)
        basicRules2024 = try container.decodeIfPresent(Reference.self, forKey: .basicRules2024)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(entries, forKey: .entries)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(!reprintedAs.isEmpty ? reprintedAs : nil, forKey: .reprintedAs)
        try container.encodeIfPresent(optionalRule?.string, forKey: .optionalRule)
        try container.encodeIfPresent(!time.isEmpty ? time.sorted() : nil, forKey: .time)
        try container.encodeIfPresent(!seeAlso.isEmpty ? seeAlso.map(\.string) : nil, forKey: .seeAlso)
        try container.encodeIfPresent(srd, forKey: .srd)
        try container.encodeIfPresent(srd52, forKey: .srd52)
        try container.encodeIfPresent(basicRules, forKey: .basicRules)
        try container.encodeIfPresent(basicRules2024, forKey: .basicRules2024)
    }
}

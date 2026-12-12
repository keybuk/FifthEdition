//
//  Spellcasting+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//
//  Derived from schema/site/entry.json
//  Version: 1.12.3

extension Spellcasting: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case type
        case source
        case page
        case id
        case inSrd = "srd"
        case inSrd52 = "srd52"
        case inBasicRules = "basicRules"
        case inBasicRules2024 = "basicRules2024"
        case headerEntries
        case constant
        case will
        case ritual
        case rest
        case restLong
        case daily
        case weekly
        case monthly
        case yearly
        case charges
        case recharge
        case legendary
        case spells
        case hidden
        case footerEntries
        case ability
        case displayAs
        case chargesItem
    }

    static let typeValue = "spellcasting"

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        // The type is required by the schema, but tolerate its absence.
        if let type = try container.decodeIfPresent(String.self, forKey: .type), type != Self.typeValue {
            throw DecodingError.dataCorruptedError(
                forKey: .type,
                in: container,
                debugDescription: "Expected type \"\(Self.typeValue)\", found \"\(type)\"",
            )
        }

        name = try container.decode(String.self, forKey: .name)
        source = try container.decodeIfPresent(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        id = try container.decodeIfPresent(String.self, forKey: .id)
        inSrd = try container.decodeIfPresent(SrdReference.self, forKey: .inSrd)
        inSrd52 = try container.decodeIfPresent(SrdReference.self, forKey: .inSrd52)
        inBasicRules = try container.decodeIfPresent(Bool.self, forKey: .inBasicRules)
        inBasicRules2024 = try container.decodeIfPresent(Bool.self, forKey: .inBasicRules2024)

        headerEntries = try container.decodeIfPresent([Entry].self, forKey: .headerEntries)

        constant = try container.decodeIfPresent([Spell].self, forKey: .constant)
        will = try container.decodeIfPresent([Spell].self, forKey: .will)
        ritual = try container.decodeIfPresent([Spell].self, forKey: .ritual)

        rest = try container.decodeIfPresent(FrequencyCoding.self, forKey: .rest)?.value
        restLong = try container.decodeIfPresent(FrequencyCoding.self, forKey: .restLong)?.value
        daily = try container.decodeIfPresent(FrequencyCoding.self, forKey: .daily)?.value
        weekly = try container.decodeIfPresent(FrequencyCoding.self, forKey: .weekly)?.value
        monthly = try container.decodeIfPresent(FrequencyCoding.self, forKey: .monthly)?.value
        yearly = try container.decodeIfPresent(FrequencyCoding.self, forKey: .yearly)?.value
        charges = try container.decodeIfPresent(FrequencyCoding.self, forKey: .charges)?.value
        recharge = try container.decodeIfPresent([Int: [Spell]].self, forKey: .recharge)
        legendary = try container.decodeIfPresent(FrequencyCoding.self, forKey: .legendary)?.value

        spells = try container.decodeIfPresent([Int: Level].self, forKey: .spells)
        hidden = try container.decodeIfPresent(Set<List>.self, forKey: .hidden)

        footerEntries = try container.decodeIfPresent([Entry].self, forKey: .footerEntries)

        ability = try container.decodeIfPresent(Ability.self, forKey: .ability)
        displayAs = try container.decodeIfPresent(DisplayAs.self, forKey: .displayAs)
        chargesItem = try container.decodeIfPresent(String.self, forKey: .chargesItem)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(name, forKey: .name)
        try container.encode(Self.typeValue, forKey: .type)
        try container.encodeIfPresent(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(id, forKey: .id)
        try container.encodeIfPresent(inSrd, forKey: .inSrd)
        try container.encodeIfPresent(inSrd52, forKey: .inSrd52)
        try container.encodeIfPresent(inBasicRules, forKey: .inBasicRules)
        try container.encodeIfPresent(inBasicRules2024, forKey: .inBasicRules2024)

        try container.encodeIfPresent(headerEntries, forKey: .headerEntries)

        try container.encodeIfPresent(constant, forKey: .constant)
        try container.encodeIfPresent(will, forKey: .will)
        try container.encodeIfPresent(ritual, forKey: .ritual)

        try container.encodeIfPresent(FrequencyCoding(rest), forKey: .rest)
        try container.encodeIfPresent(FrequencyCoding(restLong), forKey: .restLong)
        try container.encodeIfPresent(FrequencyCoding(daily), forKey: .daily)
        try container.encodeIfPresent(FrequencyCoding(weekly), forKey: .weekly)
        try container.encodeIfPresent(FrequencyCoding(monthly), forKey: .monthly)
        try container.encodeIfPresent(FrequencyCoding(yearly), forKey: .yearly)
        try container.encodeIfPresent(FrequencyCoding(charges), forKey: .charges)
        try container.encodeIfPresent(recharge, forKey: .recharge)
        try container.encodeIfPresent(FrequencyCoding(legendary), forKey: .legendary)

        try container.encodeIfPresent(spells, forKey: .spells)
        try container.encodeIfPresent(hidden, forKey: .hidden)

        try container.encodeIfPresent(footerEntries, forKey: .footerEntries)

        try container.encodeIfPresent(ability, forKey: .ability)
        try container.encodeIfPresent(displayAs, forKey: .displayAs)
        try container.encodeIfPresent(chargesItem, forKey: .chargesItem)
    }

    /// Codes ``Frequency`` as an object keyed by the number of uses, with an `e` suffix for "each".
    struct FrequencyCoding: Codable, CodingValue {
        typealias CodingKeys = DynamicCodingKey

        var value: Frequency

        init(_ value: Frequency) {
            self.value = value
        }

        init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            value = [:]
            for key in container.allKeys {
                guard let uses = Uses(key.stringValue) else {
                    throw DecodingError.dataCorruptedError(
                        forKey: key,
                        in: container,
                        debugDescription: "Invalid uses: \(key.stringValue)",
                    )
                }
                value[uses] = try container.decode([Spell].self, forKey: key)
            }
        }

        func encode(to encoder: any Encoder) throws {
            var container = encoder.container(keyedBy: CodingKeys.self)
            for (uses, spells) in value.sorted(by: { $0.key < $1.key }) {
                try container.encode(spells, forKey: CodingKeys(uses.description))
            }
        }
    }
}

extension Spellcasting.Spell: Codable {
    enum CodingKeys: String, CodingKey {
        case entry
        case hidden
    }

    public init(from decoder: any Decoder) throws {
        if let value = try? decoder.singleValueContainer().decode(String.self) {
            entry = value
        } else {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            entry = try container.decode(String.self, forKey: .entry)
            hidden = try container.decode(Bool.self, forKey: .hidden)
        }
    }

    public func encode(to encoder: any Encoder) throws {
        if let hidden {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(entry, forKey: .entry)
            try container.encode(hidden, forKey: .hidden)
        } else {
            var container = encoder.singleValueContainer()
            try container.encode(entry)
        }
    }
}

extension Spellcasting.Uses: LosslessStringConvertible {
    /// Creates uses from the coded form, e.g. `"1"` or `"3e"`.
    public init?(_ description: String) {
        var description = Substring(description)
        let each = description.hasSuffix("e")
        if each {
            description = description.dropLast()
        }
        guard let count = Int(description), count > 0 else { return nil }
        self.init(count, each: each)
    }

    public var description: String {
        each ? "\(count)e" : "\(count)"
    }
}

//
//  Prerequisite+Spell+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Prerequisite.Spell: Codable {
    enum CodingKeys: String, CodingKey {
        case filter = "choose"
        case text = "entry"
        case summary = "entrySummary"
    }

    public init(from decoder: any Decoder) throws {
        // Value is a string, or an object for a spell that matches a filter.
        guard let string = try? decoder.singleValueContainer().decode(String.self) else {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self = try .matching(filter: container.decode(String.self, forKey: .filter),
                                 text: container.decode(String.self, forKey: .text),
                                 summary: container.decodeIfPresent(String.self, forKey: .summary))
            return
        }

        // The source is left out for spells in the Player's Handbook.
        let parts = string.split(separator: "#", maxSplits: 1)
        let name = parts.first.map(String.init) ?? ""
        let uid = UID(string: name) ?? UID(name, source: "PHB")
        self = switch parts.dropFirst().first {
        // "hunger of hadar|xphb"
        case nil: .spell(uid)
        // "eldritch blast#c"
        case "c": .cantrip(uid)
        // "hex#x"
        case "x": .curse(uid)
        case let suffix?:
            throw DecodingError.dataCorrupted(.init(codingPath: decoder.codingPath,
                                                    debugDescription: "Unknown kind of spell: \(suffix)"))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .cantrip(uid):
            var container = encoder.singleValueContainer()
            try container.encode("\(uid.string)#c")
        case let .curse(uid):
            var container = encoder.singleValueContainer()
            try container.encode("\(uid.string)#x")
        case let .matching(filter: filter, text: text, summary: summary):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(filter, forKey: .filter)
            try container.encode(text, forKey: .text)
            try container.encodeIfPresent(summary, forKey: .summary)
        case let .spell(uid):
            var container = encoder.singleValueContainer()
            try container.encode(uid.string)
        }
    }
}

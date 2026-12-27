//
//  Deck+Spread+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension Deck.Spread: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case source
        case page
        case entries
        case adventureSections = "seeAlsoAdventureHeader"
        case bookSections = "seeAlsoBookHeader"
        case positions
        case outcomes
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        source = try container.decode(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
        adventureSections = try container.decodeIfPresent([Section].self, forKey: .adventureSections) ?? []
        bookSections = try container.decodeIfPresent([Section].self, forKey: .bookSections) ?? []
        positions = try container.decode([Position].self, forKey: .positions)
        outcomes = try container.decodeIfPresent(Outcomes.self, forKey: .outcomes) ?? .init()
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(!entries.isEmpty ? entries : nil, forKey: .entries)
        try container.encodeIfPresent(!adventureSections.isEmpty ? adventureSections : nil, forKey: .adventureSections)
        try container.encodeIfPresent(!bookSections.isEmpty ? bookSections : nil, forKey: .bookSections)
        try container.encode(positions, forKey: .positions)
        try container.encodeIfPresent(outcomes != .init() ? outcomes : nil, forKey: .outcomes)
    }
}

extension Deck.Spread.Outcomes: Codable {
    enum CodingKeys: String, CodingKey {
        case adventures = "adventure"
        case books = "book"
    }

    public init(from decoder: any Decoder) throws {
        // {"adventure": {"CoS": {"artifact|tarokka deck|cos": "7fe"}}}
        let container = try decoder.container(keyedBy: CodingKeys.self)
        adventures = try container.decodeIfPresent(
            [String: [Card.Identifier: String]].self,
            forKey: .adventures,
        ) ?? [:]
        books = try container.decodeIfPresent([String: [Card.Identifier: String]].self, forKey: .books) ?? [:]
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(!adventures.isEmpty ? adventures : nil, forKey: .adventures)
        try container.encodeIfPresent(!books.isEmpty ? books : nil, forKey: .books)
    }
}

extension Deck.Spread.Position: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case entries
        case suits
        case outcomes
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decodeIfPresent(String.self, forKey: .name)
        entries = try container.decode([Entry].self, forKey: .entries)
        suits = try container.decodeIfPresent(Set<Card.Suit>.self, forKey: .suits) ?? []
        outcomes = try container.decodeIfPresent(Deck.Spread.Outcomes.self, forKey: .outcomes) ?? .init()
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(name, forKey: .name)
        try container.encode(entries, forKey: .entries)
        try container.encodeIfPresent(!suits.isEmpty ? suits.sorted() : nil, forKey: .suits)
        try container.encodeIfPresent(outcomes != .init() ? outcomes : nil, forKey: .outcomes)
    }
}

extension Deck.Spread.Section: Codable {
    public init(from decoder: any Decoder) throws {
        // "Fortunes of Ravenloft|CoS|2|Fortunes of Ravenloft"
        let container = try decoder.singleValueContainer()
        let string = try container.decode(String.self)
        guard let section = Self(string: string) else {
            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Invalid section of an adventure or book: \(string)",
            )
        }
        self = section
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(string)
    }
}

//
//  SenseChange+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

extension SenseChange: Codable {
    enum CodingKeys: String, CodingKey {
        case mode
        case senses
    }

    enum SenseCodingKeys: String, CodingKey {
        case type
        case range
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let mode = try container.decode(String.self, forKey: .mode)
        guard mode == "addSenses" else {
            throw DecodingError.dataCorruptedError(forKey: .mode,
                                                   in: container,
                                                   debugDescription: "Unknown sense change: \(mode)")
        }

        // {"mode": "addSenses", "senses": {"type": "darkvision", "range": 60}}, or an array of senses.
        var sensesContainers: [KeyedDecodingContainer<SenseCodingKeys>] = []
        if var arrayContainer = try? container.nestedUnkeyedContainer(forKey: .senses) {
            while !arrayContainer.isAtEnd {
                try sensesContainers.append(arrayContainer.nestedContainer(keyedBy: SenseCodingKeys.self))
            }
        } else {
            try sensesContainers.append(container.nestedContainer(keyedBy: SenseCodingKeys.self, forKey: .senses))
        }
        self = try .append(Set(sensesContainers.map { senseContainer in
            try .sense(senseContainer.decode(Sense.self, forKey: .type),
                       range: senseContainer.decode(Int.self, forKey: .range))
        }))
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case let .append(senses):
            try container.encode("addSenses", forKey: .mode)
            var sensesContainer = container.nestedUnkeyedContainer(forKey: .senses)
            for sense in senses.sorted() {
                // A change adds only a sense with a range.
                guard case let .sense(type, range, nil) = sense else {
                    let context = EncodingError.Context(codingPath: sensesContainer.codingPath,
                                                        debugDescription: "Sense cannot be added by a change")
                    throw EncodingError.invalidValue(sense, context)
                }
                var senseContainer = sensesContainer.nestedContainer(keyedBy: SenseCodingKeys.self)
                try senseContainer.encode(type, forKey: .type)
                try senseContainer.encode(range, forKey: .range)
            }
        }
    }
}

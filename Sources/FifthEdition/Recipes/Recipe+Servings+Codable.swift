//
//  Recipe+Servings+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension Recipe.Servings: Codable {
    enum CodingKeys: String, CodingKey {
        case min
        case max
        case exact
        case note
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        if let exact = try container.decodeIfPresent(Double.self, forKey: .exact) {
            // {"exact": 4}
            count = exact...exact
        } else {
            // {"min": 4, "max": 6}
            let min = try container.decode(Double.self, forKey: .min)
            let max = try container.decode(Double.self, forKey: .max)
            guard min <= max else {
                throw DecodingError.dataCorruptedError(
                    forKey: .max,
                    in: container,
                    debugDescription: "Maximum is less than minimum: \(max)",
                )
            }
            count = min...max
        }
        note = try container.decodeIfPresent(Entry.self, forKey: .note)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        if count.lowerBound == count.upperBound {
            try container.encode(count.lowerBound, forKey: .exact)
        } else {
            try container.encode(count.lowerBound, forKey: .min)
            try container.encode(count.upperBound, forKey: .max)
        }
        try container.encodeIfPresent(note, forKey: .note)
    }
}

//
//  BastionFacility+HirelingCount+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension BastionFacility.HirelingCount: Codable {
    enum CodingKeys: String, CodingKey {
        case exact
        case min
        case max
        case space
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        if let exact = try container.decodeIfPresent(Int.self, forKey: .exact) {
            // {"exact": 1}
            number = .exact(exact)
        } else {
            let min = try container.decode(Int.self, forKey: .min)
            if let max = try container.decodeIfPresent(Int.self, forKey: .max) {
                // {"min": 1, "max": 3}
                guard min <= max else {
                    throw DecodingError.dataCorruptedError(
                        forKey: .max,
                        in: container,
                        debugDescription: "Maximum is less than minimum: \(max)",
                    )
                }
                number = .range(min...max)
            } else {
                // {"min": 2}
                number = .atLeast(min)
            }
        }
        space = try container.decodeIfPresent(BastionFacility.Space.self, forKey: .space)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        switch number {
        case let .atLeast(number):
            try container.encode(number, forKey: .min)
        case let .exact(number):
            try container.encode(number, forKey: .exact)
        case let .range(range):
            try container.encode(range.lowerBound, forKey: .min)
            try container.encode(range.upperBound, forKey: .max)
        }
        try container.encodeIfPresent(space, forKey: .space)
    }
}

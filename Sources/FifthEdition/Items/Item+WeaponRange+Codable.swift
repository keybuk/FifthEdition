//
//  Item+WeaponRange+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Item.WeaponRange: Codable {
    public init(from decoder: any Decoder) throws {
        // "20/60", or "120"
        let container = try decoder.singleValueContainer()
        let string = try container.decode(String.self)
        let distances = string.split(separator: "/", omittingEmptySubsequences: false).map { Int($0) }
        guard distances.count <= 2, let normal = distances[0] else {
            throw DecodingError.dataCorruptedError(in: container, debugDescription: "Unknown range: \(string)")
        }
        self.normal = normal

        if distances.count == 2 {
            guard let long = distances[1] else {
                throw DecodingError.dataCorruptedError(in: container, debugDescription: "Unknown range: \(string)")
            }
            self.long = long
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        if let long {
            try container.encode("\(normal)/\(long)")
        } else {
            try container.encode("\(normal)")
        }
    }
}

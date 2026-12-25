//
//  Vehicle+Dimensions+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Vehicle.Dimensions: Codable {
    public init(from decoder: any Decoder) throws {
        // ["90 ft.", "30 ft."]
        var container = try decoder.unkeyedContainer()
        length = try container.decodeFeet()
        width = try container.decodeFeet()
        guard container.isAtEnd else {
            throw DecodingError.dataCorruptedError(in: container, debugDescription: "Expected a length and a width")
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.unkeyedContainer()
        try container.encode("\(length) ft.")
        try container.encode("\(width) ft.")
    }
}

private extension UnkeyedDecodingContainer {
    /// Decodes a distance.
    /// - Returns: Distance in feet.
    /// - Throws: `DecodingError` when the next value isn't a whole number of feet.
    mutating func decodeFeet() throws -> Int {
        // "90 ft."
        let string = try decode(String.self)
        guard string.hasSuffix(" ft."), let feet = Int(string.dropLast(4)) else {
            throw DecodingError.dataCorruptedError(in: self, debugDescription: "Expected a distance in feet: \(string)")
        }
        return feet
    }
}

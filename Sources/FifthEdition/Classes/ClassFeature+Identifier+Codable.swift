//
//  ClassFeature+Identifier+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

extension ClassFeature.Identifier: Codable {
    public init(from decoder: any Decoder) throws {
        // "Rage|Barbarian|XPHB|1"
        let container = try decoder.singleValueContainer()
        let string = try container.decode(String.self)
        guard let identifier = Self(string: string) else {
            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Invalid identifier of a class feature: \(string)",
            )
        }
        self = identifier
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(string)
    }
}

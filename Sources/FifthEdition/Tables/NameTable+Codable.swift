//
//  NameTable+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension NameTable {
    enum CodingKeys: String, CodingKey {
        case page
        case option
        case dice = "diceExpression"
        case rows = "table"
    }
}

extension NameTable.Row: Codable {
    enum CodingKeys: String, CodingKey {
        case min
        case max
        case name = "result"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        rolls = try container.decodeRolls(from: .min, to: .max)
        name = try container.decode(String.self, forKey: .name)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeRolls(rolls, from: .min, to: .max)
        try container.encode(name, forKey: .name)
    }
}

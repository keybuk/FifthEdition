//
//  Entry+Table+ColumnStyle+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

extension Entry.Table.ColumnStyle: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        rawValue = try container.decode(String.self)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}

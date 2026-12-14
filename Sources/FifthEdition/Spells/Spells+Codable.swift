//
//  Spells+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.

extension Spells {
    enum CodingKeys: String, CodingKey {
        case spell
        case meta = "_meta"
    }
}

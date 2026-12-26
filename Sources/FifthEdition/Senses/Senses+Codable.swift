//
//  Senses+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

extension Senses {
    enum CodingKeys: String, CodingKey {
        case senses = "sense"
        case meta = "_meta"
    }
}

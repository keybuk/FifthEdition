//
//  Backgrounds+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Backgrounds {
    enum CodingKeys: String, CodingKey {
        case background
        case meta = "_meta"
    }
}

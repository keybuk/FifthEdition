//
//  LegendaryGroups+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension LegendaryGroups {
    enum CodingKeys: String, CodingKey {
        case legendaryGroup
        case meta = "_meta"
    }
}

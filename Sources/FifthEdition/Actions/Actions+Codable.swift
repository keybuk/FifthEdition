//
//  Actions+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

extension Actions {
    enum CodingKeys: String, CodingKey {
        case actions = "action"
        case meta = "_meta"
    }
}

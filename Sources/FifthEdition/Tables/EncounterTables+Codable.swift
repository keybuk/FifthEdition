//
//  EncounterTables+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension EncounterTables {
    enum CodingKeys: String, CodingKey {
        case groups = "encounter"
        case meta = "_meta"
    }
}

//
//  NameTables+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension NameTables {
    enum CodingKeys: String, CodingKey {
        case groups = "name"
        case meta = "_meta"
    }
}

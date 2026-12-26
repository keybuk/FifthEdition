//
//  Tables+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

extension Tables {
    enum CodingKeys: String, CodingKey {
        case tables = "table"
        case meta = "_meta"
    }
}

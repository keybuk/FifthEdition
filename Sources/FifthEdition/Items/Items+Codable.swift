//
//  Items+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Items {
    enum CodingKeys: String, CodingKey {
        case item
        case group = "itemGroup"
        case meta = "_meta"
    }
}

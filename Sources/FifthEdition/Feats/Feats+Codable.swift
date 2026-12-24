//
//  Feats+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Feats {
    enum CodingKeys: String, CodingKey {
        case feat
        case meta = "_meta"
    }
}

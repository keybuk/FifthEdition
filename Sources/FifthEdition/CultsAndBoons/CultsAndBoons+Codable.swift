//
//  CultsAndBoons+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

extension CultsAndBoons {
    enum CodingKeys: String, CodingKey {
        case cults = "cult"
        case boons = "boon"
        case meta = "_meta"
    }
}

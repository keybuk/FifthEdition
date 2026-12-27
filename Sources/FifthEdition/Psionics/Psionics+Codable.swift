//
//  Psionics+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

extension Psionics {
    enum CodingKeys: String, CodingKey {
        case psionics = "psionic"
        case meta = "_meta"
    }
}

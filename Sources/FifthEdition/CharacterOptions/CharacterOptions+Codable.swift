//
//  CharacterOptions+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension CharacterOptions {
    enum CodingKeys: String, CodingKey {
        case characterOption = "charoption"
        case meta = "_meta"
    }
}

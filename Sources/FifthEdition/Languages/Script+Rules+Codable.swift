//
//  Script+Rules+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/15/26.
//

extension Script.Rules {
    enum CodingKeys: String, CodingKey {
        case name
        case source
        case fonts
    }
}

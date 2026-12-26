//
//  Books+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

extension Books {
    enum CodingKeys: String, CodingKey {
        case books = "book"
    }
}

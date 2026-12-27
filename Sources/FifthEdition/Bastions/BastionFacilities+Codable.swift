//
//  BastionFacilities+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension BastionFacilities {
    enum CodingKeys: String, CodingKey {
        case facilities = "facility"
        case meta = "_meta"
    }
}

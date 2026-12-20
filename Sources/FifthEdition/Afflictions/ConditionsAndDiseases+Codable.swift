//
//  ConditionsAndDiseases+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

extension ConditionsAndDiseases {
    enum CodingKeys: String, CodingKey {
        case condition
        case disease
        case status
    }
}

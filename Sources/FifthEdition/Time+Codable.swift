//
//  Time+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//
//  Derived from schema/site/util-time.json
//  Version: 1.0.5

extension EffectDuration {
    enum CodingKeys: String, CodingKey {
        case type
        case duration
        case isConcentration = "concentration"
        case ends
        case condition
    }
}

extension EffectDuration.Amount {
    enum CodingKeys: String, CodingKey {
        case unit = "type"
        case amount
        case upTo
    }
}

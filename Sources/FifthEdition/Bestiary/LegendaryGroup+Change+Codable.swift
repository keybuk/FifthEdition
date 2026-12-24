//
//  LegendaryGroup+Change+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension LegendaryGroup.Change: Codable {
    enum CodingKeys: String, CodingKey {
        case lairActions
        case regionalEffects
        case mythicEncounter
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        lairActions = try container.decodeChanges(forKey: .lairActions)
        regionalEffects = try container.decodeChanges(forKey: .regionalEffects)
        mythicEncounter = try container.decodeChanges(forKey: .mythicEncounter)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(!lairActions.isEmpty ? lairActions : nil, forKey: .lairActions)
        try container.encodeIfPresent(!regionalEffects.isEmpty ? regionalEffects : nil, forKey: .regionalEffects)
        try container.encodeIfPresent(!mythicEncounter.isEmpty ? mythicEncounter : nil, forKey: .mythicEncounter)
    }
}

//
//  Rewards+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation

extension Rewards {
    enum CodingKeys: String, CodingKey {
        case rewards = "reward"
        case fluff = "rewardFluff"
        case meta = "_meta"
    }
}

extension Rewards: DecodableWithConfiguration {
    /// Decodes a container, resolving copies with parents from the container and the configuration.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied.
    /// - Throws: ``UnresolvedCopiesError`` when neither the container nor the configuration holds a parent,
    ///   and `DecodingError` when the data is not valid, or a copy leads back to itself.
    public init(from decoder: any Decoder, configuration: DecodingConfiguration) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        // List everything that is missing at once, whatever kind it is.
        var unresolved = UnresolvedCopiesError()
        rewards = try container.decodeCopies(
            Reward.self,
            forKey: .rewards,
            configuration: configuration.rewards,
            unresolved: &unresolved,
        )
        fluff = try container.decodeCopies(
            Fluff<Reward>.self,
            forKey: .fluff,
            configuration: configuration.fluff,
            unresolved: &unresolved,
        )
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
        if unresolved != UnresolvedCopiesError() {
            throw unresolved
        }
    }
}

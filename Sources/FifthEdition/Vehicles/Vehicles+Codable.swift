//
//  Vehicles+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension Vehicles {
    enum CodingKeys: String, CodingKey {
        case vehicles = "vehicle"
        case upgrades = "vehicleUpgrade"
        case fluff = "vehicleFluff"
        case meta = "_meta"
    }
}

extension Vehicles: DecodableWithConfiguration {
    /// Decodes the container, giving its content the edition of its source.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Edition of each source, for the content that doesn't say which it is for.
    /// - Throws: ``UnresolvedCopiesError`` when fluff is a copy of other fluff that isn't in the container, and
    ///   `DecodingError` when the data is not valid.
    public init(from decoder: any Decoder, configuration: SourceEditions) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        vehicles = try container.decodeContentsIfPresent(Vehicle.self, forKey: .vehicles, editions: configuration)
        upgrades = try container.decodeContentsIfPresent(
            VehicleUpgrade.self,
            forKey: .upgrades,
            editions: configuration,
        )
        fluff = try container.decodeCopies(
            Fluff<Vehicle>.self,
            forKey: .fluff,
            configuration: CopyDecodingConfiguration(editions: [:]),
        )
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
    }
}

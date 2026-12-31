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
        case meta = "_meta"
    }
}

extension Vehicles: DecodableWithConfiguration {
    /// Decodes the container, giving its content the edition of its source.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Edition of each source, for the content that doesn't say which it is for.
    /// - Throws: `DecodingError` when the data is not valid.
    public init(from decoder: any Decoder, configuration: SourceEditions) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        vehicles = try container.decodeContents(Vehicle.self, forKey: .vehicles, editions: configuration)
        upgrades = try container.decodeContents(VehicleUpgrade.self, forKey: .upgrades, editions: configuration)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
    }
}

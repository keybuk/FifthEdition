//
//  Vehicle+Copying.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import Foundation

extension Vehicle: CopyableContent {
    /// Property that a copy of a vehicle takes from its parent only when ``Copy/preserve`` holds it.
    public typealias PreservableProperty = TokenPrintingProperty
}

extension Vehicle: CopyResolvable {
    /// Decodes a copy of other content.
    ///
    /// A copy is the same kind of vehicle as its parent, whose type makes the copy.
    ///
    /// - Parameters:
    ///   - decoder: Decoder for the content.
    ///   - parent: Content that the copy starts from.
    ///   - templates: Templates by identity, of which vehicles have none.
    /// - Throws: `DecodingError` when the data is not valid, or a change can't be made.
    init(from decoder: any Decoder, copying parent: Self, templates _: [UID: Never]) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        if let type = try container.decodeIfPresent(VehicleType.self, forKey: .vehicleType),
           type != parent.vehicleType
        {
            throw DecodingError.dataCorruptedError(
                forKey: .vehicleType,
                in: container,
                debugDescription: "Copy of \(parent.uid.string) is not the same type of vehicle",
            )
        }

        switch parent {
        case let .creature(creature, terrains):
            self = try .creature(
                Creature(from: decoder, copying: creature, templates: [:]),
                terrains: container.decodeIfPresent(Set<Terrain>.self, forKey: .terrains) ?? terrains,
            )
        case let .elementalAirship(elementalAirship):
            self = try .elementalAirship(ElementalAirship(from: decoder, copying: elementalAirship, templates: [:]))
        case let .infernalWarMachine(infernalWarMachine):
            self = try .infernalWarMachine(
                InfernalWarMachine(from: decoder, copying: infernalWarMachine, templates: [:]),
            )
        case let .object(object, terrains, parentCapacity, cargo, dimensions):
            var capacity = try Capacity(from: decoder)
            capacity.crew = capacity.crew ?? parentCapacity.crew
            capacity.crewNote = capacity.crewNote ?? parentCapacity.crewNote
            capacity.passengers = capacity.passengers ?? parentCapacity.passengers
            self = try .object(
                Object(from: decoder, copying: object, templates: [:]),
                terrains: container.decodeIfPresent(Set<Terrain>.self, forKey: .terrains) ?? terrains,
                capacity: capacity,
                cargo: container.decodeIfPresent(Cargo.self, forKey: .cargo) ?? cargo,
                dimensions: container.decodeIfPresent(Dimensions.self, forKey: .dimensions) ?? dimensions,
            )
        case let .ship(ship): self = try .ship(Ship(from: decoder, copying: ship, templates: [:]))
        case let .spelljammer(spelljammer):
            self = try .spelljammer(Spelljammer(from: decoder, copying: spelljammer, templates: [:]))
        }
    }

    /// Type of the vehicle, as it is coded.
    private var vehicleType: VehicleType {
        switch self {
        case .creature: .creature
        case .elementalAirship: .elementalAirship
        case .infernalWarMachine: .infernalWarMachine
        case .object: .object
        case .ship: .ship
        case .spelljammer: .spelljammer
        }
    }
}

public extension Vehicle {
    /// Vehicle that this is a copy of.
    ///
    /// Set when the vehicle is decoded as a ``Copy`` of its parent. It is encoded along with every property that was
    /// taken from the parent.
    var copyOf: UID? {
        switch self {
        case let .creature(creature, _): creature.copyOf
        case let .elementalAirship(elementalAirship): elementalAirship.copyOf
        case let .infernalWarMachine(infernalWarMachine): infernalWarMachine.copyOf
        case let .object(object, _, _, _, _): object.copyOf
        case let .ship(ship): ship.copyOf
        case let .spelljammer(spelljammer): spelljammer.copyOf
        }
    }
}

//
//  Vehicle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

/// Vehicle, such as a ship.
///
/// The books describe each kind of vehicle in its own way, so a vehicle is one of several types. A few are described as
/// a creature or an object, with the properties of a vehicle besides.
///
/// ## Parsing
/// The collection of vehicles in the 5etools data is obtained by parsing ``Vehicles`` and iterating the
/// ``Vehicles/vehicles`` collection.
public enum Vehicle: Equatable, Hashable, Sendable {
    /// Vehicle that is described as a creature.
    ///
    /// - Parameters:
    ///   - creature: Stat block of the vehicle.
    ///   - terrains: Where the vehicle travels.
    case creature(_ creature: Creature, terrains: Set<Terrain> = [])

    /// Airship that is kept aloft by a bound elemental.
    case elementalAirship(ElementalAirship)

    /// Vehicle that the devils of Avernus fight in.
    case infernalWarMachine(InfernalWarMachine)

    /// Vehicle that is described as an object.
    ///
    /// - Parameters:
    ///   - object: Object that is the vehicle.
    ///   - terrains: Where the vehicle travels.
    ///   - capacity: How many creatures the vehicle carries.
    ///   - cargo: How much cargo the vehicle carries.
    ///   - dimensions: How long and wide the vehicle is.
    case object(
        _ object: Object,
        terrains: Set<Terrain> = [],
        capacity: Capacity = Capacity(),
        cargo: Cargo? = nil,
        dimensions: Dimensions? = nil,
    )

    /// Ship that sails on water, or through the air.
    case ship(Ship)

    /// Ship that travels through Wildspace and the Astral Sea.
    case spelljammer(Spelljammer)
}

extension Vehicle: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .vehicle

    /// Content of the case, whose properties are those of the vehicle.
    private var content: any EditionStoring & FluffProviding & TokenProviding {
        get {
            switch self {
            case let .creature(creature, _): creature
            case let .elementalAirship(elementalAirship): elementalAirship
            case let .infernalWarMachine(infernalWarMachine): infernalWarMachine
            case let .object(object, _, _, _, _): object
            case let .ship(ship): ship
            case let .spelljammer(spelljammer): spelljammer
            }
        }
        set {
            switch (self, newValue) {
            case let (.creature(_, terrains), creature as Creature):
                self = .creature(creature, terrains: terrains)
            case let (.object(_, terrains, capacity, cargo, dimensions), object as Object):
                self = .object(
                    object,
                    terrains: terrains,
                    capacity: capacity,
                    cargo: cargo,
                    dimensions: dimensions,
                )
            case let (.elementalAirship, elementalAirship as ElementalAirship):
                self = .elementalAirship(elementalAirship)
            case let (.infernalWarMachine, infernalWarMachine as InfernalWarMachine):
                self = .infernalWarMachine(infernalWarMachine)
            case let (.ship, ship as Ship): self = .ship(ship)
            case let (.spelljammer, spelljammer as Spelljammer): self = .spelljammer(spelljammer)
            // Only properties of the content are changed, never its type.
            default: break
            }
        }
    }

    /// Name of the vehicle.
    public var name: String {
        get { content.name }
        set { content.name = newValue }
    }

    /// Source identifier this vehicle comes from.
    public var source: String {
        get { content.source }
        set { content.source = newValue }
    }

    /// Page number in ``source``.
    public var page: Page? {
        get { content.page }
        set { content.page = newValue }
    }

    /// Whether this vehicle is present in SRD 5.1.
    public var srd: Reference? {
        get { content.srd }
        set { content.srd = newValue }
    }

    /// Whether this vehicle is present in SRD 5.2.
    public var srd52: Reference? {
        get { content.srd52 }
        set { content.srd52 = newValue }
    }

    /// Whether this vehicle is present in 5e/2014 Basic Rules.
    public var basicRules: Reference? {
        get { content.basicRules }
        set { content.basicRules = newValue }
    }

    /// Whether this vehicle is present in 5.5e/2024 Basic Rules
    public var basicRules2024: Reference? {
        get { content.basicRules2024 }
        set { content.basicRules2024 = newValue }
    }

    /// Where the vehicle is reprinted.
    public var reprintedAs: Set<Reprint> {
        get { content.reprintedAs }
        set { content.reprintedAs = newValue }
    }
}

extension Vehicle: EditionStoring {
    /// Edition that the vehicle's edition was set to, or `nil` when it is inferred.
    var _edition: Edition? {
        get { content._edition }
        set { content._edition = newValue }
    }
}

extension Vehicle: FluffProviding {
    /// Kind of content that the fluff of a vehicle is, even when it is described as a creature or an object.
    public static let fluffEntity: Entity = .vehicleFluff

    /// Whether there is lore about the vehicle.
    public var hasFluff: Bool {
        get { content.hasFluff }
        set { content.hasFluff = newValue }
    }

    /// Whether there are images of the vehicle.
    public var hasFluffImages: Bool {
        get { content.hasFluffImages }
        set { content.hasFluffImages = newValue }
    }
}

extension Vehicle: TokenProviding {
    /// Relative path, within the 5etools image archive, of the directory with the tokens of vehicles.
    ///
    /// This is also where the token of a vehicle that is described as a creature or an object is found, so use the
    /// ``tokenPath`` of the vehicle rather than that of the creature or object.
    public static let tokenDirectory: String = "vehicles/tokens"

    /// Whether the vehicle has a token image.
    public var hasToken: Bool {
        get { content.hasToken }
        set { content.hasToken = newValue }
    }

    /// Vehicle whose token image this vehicle uses.
    public var token: CreatureToken? {
        get { content.token }
        set { content.token = newValue }
    }

    /// Token image, as a path or URL.
    ///
    /// For homebrew use only.
    public var tokenHref: MediaHref? {
        get { content.tokenHref }
        set { content.tokenHref = newValue }
    }
}

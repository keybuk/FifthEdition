//
//  Vehicle+Ship.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Vehicle {
    /// Ship that sails on water, or through the air.
    ///
    /// A ship is made of components, such as a helm, sails, and weapons, that each have their own hit points. On its
    /// turn it takes actions with them, as many as its crew allows.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Ship: Equatable, Hashable, Sendable {
        // MARK: Name

        /// Name of the ship.
        public var name: String

        // MARK: Source

        /// Source identifier this ship comes from.
        public var source: String

        /// Page number in ``source``.
        public var page: Page?

        /// Whether this ship is present in SRD 5.1.
        public var srd: Reference?

        /// Whether this ship is present in SRD 5.2.
        public var srd52: Reference?

        /// Whether this ship is present in 5e/2014 Basic Rules.
        public var basicRules: Reference?

        /// Whether this ship is present in 5.5e/2024 Basic Rules
        public var basicRules2024: Reference?

        /// Whether this ship is from a legacy source.
        public var isLegacy: Bool = false

        /// Other sources that the ship comes from.
        public var otherSources: Set<Citation> = []

        /// Sources that reference the ship.
        public var referenceSources: Set<String> = []

        /// Where the ship is reprinted.
        public var reprintedAs: Set<Reprint> = []

        /// Edition that ``edition`` was set to, or `nil` when it is inferred.
        @Init(.public, label: "edition")
        var _edition: Edition?

        /// Ship that this is a copy of.
        ///
        /// Set when the ship is decoded as a ``Copy`` of its parent. It is encoded along with every property that was
        /// taken from the parent.
        public var copyOf: UID?

        // MARK: Stats

        /// Size of the ship.
        public var size: Size?

        /// How long and wide the ship is.
        public var dimensions: Dimensions?

        /// Where the ship travels.
        public var terrains: Set<Terrain> = []

        /// How many creatures the ship carries.
        public var capacity: Capacity = .init()

        /// How much cargo the ship carries.
        public var cargo: Cargo?

        /// How far the ship travels in an hour.
        public var pace: Pace?

        /// Ability scores of the ship.
        public var abilities: [Ability: AbilityScore] = [:]

        /// Types of damage that the ship is vulnerable to.
        public var damageVulnerabilities: Set<Susceptible> = []

        /// Types of damage that the ship resists.
        public var damageResistances: Set<Susceptible> = []

        /// Types of damage that the ship is immune to.
        public var damageImmunities: Set<Susceptible> = []

        /// Conditions that the ship is immune to.
        public var conditionImmunities: Set<Susceptible> = []

        /// How hard the ship is to damage.
        public var hull: Hull?

        /// Fewest crew that the ship needs in order to take each number of actions on its turn.
        public var actionThresholds: [Int: Int] = [:]

        // MARK: Entry

        /// Actions that the ship can take on its turn.
        public var actions: [Entry] = []

        /// Traits of the ship.
        public var traits: [Creature.Trait] = []

        /// Components that steer the ship, such as a helm.
        public var controls: [Component] = []

        /// Components that move the ship, such as sails.
        public var movements: [Component] = []

        /// Weapons of the ship.
        public var weapons: [Component] = []

        /// Components of no particular kind.
        public var otherComponents: [Component] = []

        // MARK: Media

        /// Whether the ship has a token image.
        public var hasToken: Bool = false

        /// Token image creator.
        public var tokenCredit: String?

        /// Whether token image is custom or otherwise unofficial.
        public var isTokenCustom: Bool = false

        /// Vehicle whose token image this ship uses.
        public var token: CreatureToken?

        /// Token image, as a path or URL.
        ///
        /// For homebrew use only.
        public var tokenHref: MediaHref?

        /// Three-dimensional model of the token, as a path or URL.
        ///
        /// For homebrew use only.
        public var tokenHref3D: MediaHref?

        /// Whether there is lore about the ship.
        public var hasFluff: Bool = false

        /// Whether there are images of the ship.
        public var hasFluffImages: Bool = false
    }
}

extension Vehicle.Ship: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .vehicle
}

extension Vehicle.Ship: EditionStoring {}

extension Vehicle.Ship: FluffProviding {
    /// Kind of content that the fluff of a vehicle is.
    public static let fluffEntity: Entity = .vehicleFluff
}

extension Vehicle.Ship: TokenProviding {
    /// Relative path, within the 5etools image archive, of the directory with the tokens of vehicles.
    public static let tokenDirectory: String = Vehicle.tokenDirectory
}

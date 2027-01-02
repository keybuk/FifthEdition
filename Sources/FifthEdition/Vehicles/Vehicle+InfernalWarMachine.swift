//
//  Vehicle+InfernalWarMachine.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Vehicle {
    /// Vehicle that the devils of Avernus fight in.
    ///
    /// An infernal war machine burns the souls of mortals as its fuel. Each member of its crew operates one of its
    /// stations.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct InfernalWarMachine: Equatable, Hashable, Sendable {
        // MARK: Name

        /// Name of the war machine.
        public var name: String

        // MARK: Source

        /// Source identifier this war machine comes from.
        public var source: String

        /// Page number in ``source``.
        public var page: Page?

        /// Whether this war machine is present in SRD 5.1.
        public var srd: Reference?

        /// Whether this war machine is present in SRD 5.2.
        public var srd52: Reference?

        /// Whether this war machine is present in 5e/2014 Basic Rules.
        public var basicRules: Reference?

        /// Whether this war machine is present in 5.5e/2024 Basic Rules
        public var basicRules2024: Reference?

        /// Whether this war machine is from a legacy source.
        public var isLegacy: Bool = false

        /// Other sources that the war machine comes from.
        public var otherSources: Set<Citation> = []

        /// Sources that reference the war machine.
        public var referenceSources: Set<String> = []

        /// Where the war machine is reprinted.
        public var reprintedAs: Set<Reprint> = []

        /// Edition that ``edition`` was set to, or `nil` when it is inferred.
        @Init(.public, label: "edition")
        var _edition: Edition?

        /// War machine that this is a copy of.
        ///
        /// Set when the war machine is decoded as a ``Copy`` of its parent. It is encoded along with every property
        /// that was taken from the parent.
        public var copyOf: UID?

        // MARK: Stats

        /// Size of the war machine.
        public var size: Size?

        /// Weight of the war machine.
        public var weight: Item.Weight?

        /// Where the war machine travels.
        public var terrains: Set<Terrain> = []

        /// Number of Medium creatures that the war machine has room for.
        public var creatureCapacity: Int?

        /// Weight of the cargo that the war machine carries.
        public var cargo: Item.Weight?

        /// How hard the war machine is to hit, or `nil` when that is for its Dexterity to say.
        ///
        /// See ``armorClass(isMoving:)``.
        public var armorClass: Int?

        /// Damage that the war machine takes before it is destroyed.
        public var hitPoints: Vehicle.HitPoints?

        /// Speed of the war machine in feet.
        public var speed: Int?

        /// Ability scores of the war machine.
        public var abilities: [Ability: AbilityScore] = [:]

        /// Types of damage that the war machine is vulnerable to.
        public var damageVulnerabilities: Set<Susceptible> = []

        /// Types of damage that the war machine resists.
        public var damageResistances: Set<Susceptible> = []

        /// Types of damage that the war machine is immune to.
        public var damageImmunities: Set<Susceptible> = []

        /// Conditions that the war machine is immune to.
        public var conditionImmunities: Set<Susceptible> = []

        // MARK: Entry

        /// Traits of the war machine.
        public var traits: [Creature.Trait] = []

        /// Places on the war machine that a creature can take an action from.
        public var actionStations: [Creature.Action] = []

        /// Reactions that the crew can take.
        public var reactions: [Creature.Action] = []

        // MARK: Media

        /// Whether the war machine has a token image.
        public var hasToken: Bool = false

        /// Token image creator.
        public var tokenCredit: String?

        /// Whether token image is custom or otherwise unofficial.
        public var isTokenCustom: Bool = false

        /// Vehicle whose token image this war machine uses.
        public var token: CreatureToken?

        /// Token image, as a path or URL.
        ///
        /// For homebrew use only.
        public var tokenHref: MediaHref?

        /// Three-dimensional model of the token, as a path or URL.
        ///
        /// For homebrew use only.
        public var tokenHref3D: MediaHref?

        /// Whether there is lore about the war machine.
        public var hasFluff: Bool = false

        /// Whether there are images of the war machine.
        public var hasFluffImages: Bool = false
    }
}

extension Vehicle.InfernalWarMachine: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .vehicle
}

extension Vehicle.InfernalWarMachine: EditionStoring {}

extension Vehicle.InfernalWarMachine: FluffProviding {
    /// Kind of content that the fluff of a vehicle is.
    public static let fluffEntity: Entity = .vehicleFluff
}

extension Vehicle.InfernalWarMachine: TokenProviding {
    /// Relative path, within the 5etools image archive, of the directory with the tokens of vehicles.
    public static let tokenDirectory: String = Vehicle.tokenDirectory
}

public extension Vehicle.InfernalWarMachine {
    /// Returns how hard the war machine is to hit.
    ///
    /// Every war machine has the same armor, and one that is quick is harder to hit while it moves.
    ///
    /// - Parameter isMoving: Whether the war machine is moving.
    /// - Returns: The Armor Class.
    func armorClass(isMoving: Bool) -> Int {
        if let armorClass { return armorClass }
        guard isMoving,
              let dexterity = abilities[.dexterity],
              case let .modifier(modifier)? = AbilityModifier(dexterity)
        else { return 19 }

        return 19 + modifier
    }
}

//
//  Vehicle+ElementalAirship.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Vehicle {
    /// Airship that is kept aloft by a bound elemental, as those of Eberron are.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct ElementalAirship: Equatable, Hashable, Sendable {
        // MARK: Name

        /// Name of the airship.
        public var name: String

        // MARK: Source

        /// Source identifier this airship comes from.
        public var source: String

        /// Page number in ``source``.
        public var page: Page?

        /// Whether this airship is present in SRD 5.1.
        public var srd: Reference?

        /// Whether this airship is present in SRD 5.2.
        public var srd52: Reference?

        /// Whether this airship is present in 5e/2014 Basic Rules.
        public var basicRules: Reference?

        /// Whether this airship is present in 5.5e/2024 Basic Rules
        public var basicRules2024: Reference?

        /// Whether this airship is from a legacy source.
        public var isLegacy: Bool = false

        /// Other sources that the airship comes from.
        public var otherSources: Set<Citation> = []

        /// Sources that reference the airship.
        public var referenceSources: Set<String> = []

        /// Where the airship is reprinted.
        public var reprintedAs: Set<Reprint> = []

        /// Edition that ``edition`` was set to, or `nil` when it is inferred.
        @Init(.public, label: "edition")
        var _edition: Edition?

        /// Airship that this is a copy of.
        ///
        /// Set when the airship is decoded as a ``Copy`` of its parent. It is encoded along with every property that
        /// was taken from the parent.
        public var copyOf: UID?

        // MARK: Stats

        /// Where the airship travels.
        public var terrains: Set<Terrain> = []

        /// How many creatures the airship carries.
        public var capacity: Capacity = .init()

        /// How much cargo the airship carries.
        public var cargo: Cargo?

        /// How far the airship travels in an hour, for each way that it moves.
        public var paces: [Movement: Pace] = [:]

        /// Speeds of the airship.
        public var speeds: Speeds?

        /// How hard the airship is to damage.
        public var hull: Hull?

        /// What the airship costs.
        public var cost: Cost?

        // MARK: Entry

        /// Places on the airship that its crew operate, such as the helm.
        public var stations: [Station] = []

        /// Weapons of the airship.
        public var weapons: [Station] = []

        // MARK: Media

        /// Whether the airship has a token image.
        public var hasToken: Bool = false

        /// Token image creator.
        public var tokenCredit: String?

        /// Whether token image is custom or otherwise unofficial.
        public var isTokenCustom: Bool = false

        /// Vehicle whose token image this airship uses.
        public var token: CreatureToken?

        /// Token image, as a path or URL.
        ///
        /// For homebrew use only.
        public var tokenHref: MediaHref?

        /// Three-dimensional model of the token, as a path or URL.
        ///
        /// For homebrew use only.
        public var tokenHref3D: MediaHref?

        /// Whether there is lore about the airship.
        public var hasFluff: Bool = false

        /// Whether there are images of the airship.
        public var hasFluffImages: Bool = false
    }
}

extension Vehicle.ElementalAirship: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .vehicle
}

extension Vehicle.ElementalAirship: EditionStoring {}

extension Vehicle.ElementalAirship: FluffProviding {
    /// Kind of content that the fluff of a vehicle is.
    public static let fluffEntity: Entity = .vehicleFluff
}

extension Vehicle.ElementalAirship: TokenProviding {
    /// Relative path, within the 5etools image archive, of the directory with the tokens of vehicles.
    public static let tokenDirectory: String = Vehicle.tokenDirectory
}

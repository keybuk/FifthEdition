//
//  Vehicle+Spelljammer.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Vehicle {
    /// Ship that travels through Wildspace and the Astral Sea.
    ///
    /// A spelljammer has a magical chair, called a spelljamming helm, that moves it. Its crew operate its weapons.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Spelljammer: Equatable, Hashable, Sendable {
        // MARK: Name

        /// Name of the spelljammer.
        public var name: String

        // MARK: Source

        /// Source identifier this spelljammer comes from.
        public var source: String

        /// Page number in ``source``.
        public var page: Page?

        /// Whether this spelljammer is present in SRD 5.1.
        public var srd: Reference?

        /// Whether this spelljammer is present in SRD 5.2.
        public var srd52: Reference?

        /// Whether this spelljammer is present in 5e/2014 Basic Rules.
        public var basicRules: Reference?

        /// Whether this spelljammer is present in 5.5e/2024 Basic Rules
        public var basicRules2024: Reference?

        /// Whether this spelljammer is from a legacy source.
        public var isLegacy: Bool = false

        /// Other sources that the spelljammer comes from.
        public var otherSources: Set<Citation> = []

        /// Sources that reference the spelljammer.
        public var referenceSources: Set<String> = []

        /// Where the spelljammer is reprinted.
        public var reprintedAs: Set<Reprint> = []

        /// Edition that ``edition`` was set to, or `nil` when it is inferred.
        @Init(.public, label: "edition")
        var _edition: Edition?

        /// Spelljammer that this is a copy of.
        ///
        /// Set when the spelljammer is decoded as a ``Copy`` of its parent. It is encoded along with every property
        /// that was taken from the parent.
        public var copyOf: UID?

        // MARK: Stats

        /// How long and wide the spelljammer is.
        public var dimensions: Dimensions?

        /// Where the spelljammer travels.
        public var terrains: Set<Terrain> = []

        /// How many creatures the spelljammer carries.
        public var capacity: Capacity = .init()

        /// How much cargo the spelljammer carries.
        public var cargo: Cargo?

        /// How far the spelljammer travels in an hour, for each way that it moves.
        public var paces: [Movement: Pace] = [:]

        /// Speeds of the spelljammer.
        public var speeds: Speeds?

        /// How hard the spelljammer is to damage.
        public var hull: Hull?

        /// What the spelljammer costs.
        public var cost: Cost?

        // MARK: Entry

        /// Weapons of the spelljammer.
        public var weapons: [Station] = []

        // MARK: Media

        /// Whether the spelljammer has a token image.
        public var hasToken: Bool = false

        /// Token image creator.
        public var tokenCredit: String?

        /// Whether token image is custom or otherwise unofficial.
        public var isTokenCustom: Bool = false

        /// Vehicle whose token image this spelljammer uses.
        public var token: CreatureToken?

        /// Token image, as a path or URL.
        ///
        /// For homebrew use only.
        public var tokenHref: MediaHref?

        /// Three-dimensional model of the token, as a path or URL.
        ///
        /// For homebrew use only.
        public var tokenHref3D: MediaHref?

        /// Whether there is lore about the spelljammer.
        public var hasFluff: Bool = false

        /// Whether there are images of the spelljammer.
        public var hasFluffImages: Bool = false
    }
}

extension Vehicle.Spelljammer: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .vehicle
}

extension Vehicle.Spelljammer: EditionStoring {}

extension Vehicle.Spelljammer: FluffProviding {
    /// Kind of content that the fluff of a vehicle is.
    public static let fluffEntity: Entity = .vehicleFluff
}

extension Vehicle.Spelljammer: TokenProviding {
    /// Relative path, within the 5etools image archive, of the directory with the tokens of vehicles.
    public static let tokenDirectory: String = Vehicle.tokenDirectory
}

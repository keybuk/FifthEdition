//
//  Prerequisite+Membership.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import RawRepresentableOptions

public extension Prerequisite {
    /// Organization that the character must be a member of.
    @RawRepresentableOptions
    struct Membership: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// The Bejeweled Conclave.
        @Option("Bejeweled Conclave") public static var bejeweledConclave: Self

        /// The Bringers of Cosmic Dawn.
        @Option("Bringers of Cosmic Dawn") public static var bringersOfCosmicDawn: Self

        /// The Covenant of the Grave.
        @Option("Covenant of the Grave") public static var covenantOfTheGrave: Self

        /// The Crucible Keepers.
        @Option("Crucible Keepers") public static var crucibleKeepers: Self

        /// The Cult of the Dragon, who think that dragons would look better undead.
        @Option("Cult of the Dragon") public static var cultOfTheDragon: Self

        /// The Emerald Enclave, who keep the wild and civilization in balance.
        @Option("Emerald Enclave") public static var emeraldEnclave: Self

        /// The Harpers, who definitely aren't spies.
        @Option("Harpers") public static var harpers: Self

        /// The Horizon Weavers.
        @Option("Horizon Weavers") public static var horizonWeavers: Self

        /// The Lords' Alliance of cities.
        @Option("Lords' Alliance") public static var lordsAlliance: Self

        /// The Ninth Quill.
        @Option("Ninth Quill") public static var ninthQuill: Self

        /// The Order of the Gauntlet, who smite first.
        @Option("Order of the Gauntlet") public static var orderOfTheGauntlet: Self

        /// The Phantasmic Circus.
        @Option("Phantasmic Circus") public static var phantasmicCircus: Self

        /// The Purple Dragon Knights of Cormyr.
        @Option("Purple Dragon Knights") public static var purpleDragonKnights: Self

        /// The Red Wizards of Thay.
        @Option("Red Wizards") public static var redWizards: Self

        /// The Seers of Sea and Sky.
        @Option("Seers of Sea and Sky") public static var seersOfSeaAndSky: Self

        /// The Sheltering Hands.
        @Option("Sheltering Hands") public static var shelteringHands: Self

        /// The Zhentarim, who are happy to help, for a price.
        @Option("Zhentarim") public static var zhentarim: Self
    }
}

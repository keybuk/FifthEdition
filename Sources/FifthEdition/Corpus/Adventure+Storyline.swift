//
//  Adventure+Storyline.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import RawRepresentableOptions

public extension Adventure {
    /// Storyline common to one or more adventures.
    ///
    /// Homebrew adds storylines of its own, which have no option.
    @RawRepresentableOptions
    struct Storyline: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// Adventures of the franchises of Acquisitions Incorporated, for profit.
        @Option("Acquisitions Incorporated") public static var acquisitionsIncorporated: Self

        /// Adventures at a single location, from the Adventure Atlas series.
        @Option("Adventure Atlas") public static var adventureAtlas: Self

        /// Adventures that accompany the Magic: The Gathering set.
        @Option("Adventures in the Forgotten Realms") public static var adventuresInTheForgottenRealms: Self

        /// Adventures based on the animated series, for those who remember the roller coaster.
        @Option("Animated Series") public static var animatedSeries: Self

        /// Adventures that begin in the city of Baldur's Gate, and don't always stay there.
        @Option("Baldur's Gate") public static var baldursGate: Self

        /// Mysteries that each begin with a book in the library of Candlekeep.
        @Option("Candlekeep Mysteries") public static var candlekeepMysteries: Self

        /// Adventures from the world of the Critical Role show.
        @Option("Critical Role") public static var criticalRole: Self

        /// Adventures that each feature a dragon.
        @Option("Dragon Delves") public static var dragonDelves: Self

        /// Adventures on Krynn, during the War of the Lance.
        @Option("Dragonlance") public static var dragonlance: Self

        /// Adventures in Eberron, where magic runs the trains.
        @Option("Eberron") public static var eberron: Self

        /// Adventures against the cults of Elemental Evil.
        @Option("Elemental Evil") public static var elementalEvil: Self

        /// Adventures from the Essentials Kit, and those that continue it.
        @Option("Essentials Kit") public static var essentialsKit: Self

        /// Adventures published to raise money for the Extra Life charity.
        @Option("Extra Life") public static var extraLife: Self

        /// Adventures for younger players.
        @Option("Family Friendly") public static var familyFriendly: Self

        /// Adventures in the Forgotten Realms that belong to no other storyline.
        @Option("Forgotten Realms") public static var forgottenRealms: Self

        /// Adventures in and around the port of Saltmarsh, most of them wet.
        @Option("Ghosts of Saltmarsh") public static var ghostsOfSaltmarsh: Self

        /// The adventure Giants of the Star Forge.
        @Option("Giants of the Star Forge") public static var giantsOfTheStarForge: Self

        /// Adventures that accompany the Heroes' Feast cookbooks.
        @Option("Heroes' Feast") public static var heroesFeast: Self

        /// Adventures in the frozen north of Icewind Dale.
        @Option("Icewind Dale") public static var icewindDale: Self

        /// Adventures published for the International Day of Play.
        @Option("International Day of Play") public static var internationalDayOfPlay: Self

        /// Adventures on the plane of Ixalan, from Magic: The Gathering.
        @Option("Ixalan") public static var ixalan: Self

        /// Adventures that set out from the Radiant Citadel.
        @Option("Journeys through the Radiant Citadel") public static var journeysThroughTheRadiantCitadel: Self

        /// Heists on behalf of the Golden Vault.
        @Option("Keys from the Golden Vault") public static var keysFromTheGoldenVault: Self

        /// Adventures that accompany LEGO sets. Mind your feet.
        @Option("LEGO") public static var lego: Self

        /// Adventures in the world of Minecraft.
        @Option("Minecraft") public static var minecraft: Self

        /// Adventures that belong to no storyline.
        @Option("Miscellaneous") public static var miscellaneous: Self

        /// Adventures on the plane of Theros, from Magic: The Gathering.
        @Option("Mythic Odysseys of Theros") public static var mythicOdysseysOfTheros: Self

        /// Adventures published with NERDS candy.
        @Option("NERDS Restoring Harmony") public static var nerdsRestoringHarmony: Self

        /// Adventures among the planes.
        @Option("Planescape") public static var planescape: Self

        /// Adventures reached by the doors of the Infinite Staircase.
        @Option("Quests from the Infinite Staircase") public static var questsFromTheInfiniteStaircase: Self

        /// Adventures in the Underdark, with the demon lords loose in it.
        @Option("Rage of Demons") public static var rageOfDemons: Self

        /// Adventures in the Domains of Dread.
        @Option("Ravenloft") public static var ravenloft: Self

        /// Adventures in the city of Ravnica, from Magic: The Gathering.
        @Option("Ravnica") public static var ravnica: Self

        /// Adventures based on the Rick and Morty show.
        @Option("Rick and Morty") public static var rickAndMorty: Self

        /// Adventures of the Shadow Realm storyline.
        @Option("Shadow Realm") public static var shadowRealm: Self

        /// Adventures aboard spelljamming ships.
        @Option("Spelljammer") public static var spelljammer: Self

        /// Adventures from the starter sets, and those that continue them.
        @Option("Starter Set") public static var starterSet: Self

        /// Adventures among the giants of the Storm King's Thunder storyline.
        @Option("Storm King's Thunder") public static var stormKingsThunder: Self

        /// Adventures based on the Stranger Things show.
        @Option("Stranger Things") public static var strangerThings: Self

        /// Adventures at the university of Strixhaven, from Magic: The Gathering.
        @Option("Strixhaven") public static var strixhaven: Self

        /// Adventures told of in the taproom of the Yawning Portal.
        @Option("Tales from the Yawning Portal") public static var talesFromTheYawningPortal: Self

        /// Adventures against the Red Wizards of Thay.
        @Option("Thay") public static var thay: Self

        /// Adventures that visit the Witchlight Carnival, and the Feywild beyond it.
        @Option("The Wild Beyond the Witchlight") public static var theWildBeyondTheWitchlight: Self

        /// Adventures in the jungles of Chult.
        @Option("Tomb of Annihilation") public static var tombOfAnnihilation: Self

        /// Adventures against the Cult of the Dragon.
        @Option("Tyranny of Dragons") public static var tyrannyOfDragons: Self

        /// Adventures against the lich Vecna.
        @Option("Vecna") public static var vecna: Self

        /// Adventures in the city of Waterdeep, and a long way beneath it.
        @Option("Waterdeep") public static var waterdeep: Self

        /// Adventures on the continent of Wildemount.
        @Option("Wildemount") public static var wildemount: Self

        /// Adventures on Azeroth.
        @Option("World of Warcraft") public static var worldOfWarcraft: Self
    }
}

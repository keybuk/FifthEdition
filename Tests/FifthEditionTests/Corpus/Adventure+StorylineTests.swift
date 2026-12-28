//
//  Adventure+StorylineTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct AdventureStorylineCodableTests {
    static let expectedValues: [(Adventure.Storyline, String)] = [
        (.acquisitionsIncorporated, "Acquisitions Incorporated"),
        (.adventureAtlas, "Adventure Atlas"),
        (.adventuresInTheForgottenRealms, "Adventures in the Forgotten Realms"),
        (.animatedSeries, "Animated Series"),
        (.baldursGate, "Baldur's Gate"),
        (.candlekeepMysteries, "Candlekeep Mysteries"),
        (.criticalRole, "Critical Role"),
        (.dragonDelves, "Dragon Delves"),
        (.dragonlance, "Dragonlance"),
        (.eberron, "Eberron"),
        (.elementalEvil, "Elemental Evil"),
        (.essentialsKit, "Essentials Kit"),
        (.extraLife, "Extra Life"),
        (.familyFriendly, "Family Friendly"),
        (.forgottenRealms, "Forgotten Realms"),
        (.ghostsOfSaltmarsh, "Ghosts of Saltmarsh"),
        (.giantsOfTheStarForge, "Giants of the Star Forge"),
        (.heroesFeast, "Heroes' Feast"),
        (.icewindDale, "Icewind Dale"),
        (.internationalDayOfPlay, "International Day of Play"),
        (.ixalan, "Ixalan"),
        (.journeysThroughTheRadiantCitadel, "Journeys through the Radiant Citadel"),
        (.keysFromTheGoldenVault, "Keys from the Golden Vault"),
        (.lego, "LEGO"),
        (.minecraft, "Minecraft"),
        (.miscellaneous, "Miscellaneous"),
        (.mythicOdysseysOfTheros, "Mythic Odysseys of Theros"),
        (.nerdsRestoringHarmony, "NERDS Restoring Harmony"),
        (.planescape, "Planescape"),
        (.questsFromTheInfiniteStaircase, "Quests from the Infinite Staircase"),
        (.rageOfDemons, "Rage of Demons"),
        (.ravenloft, "Ravenloft"),
        (.ravnica, "Ravnica"),
        (.rickAndMorty, "Rick and Morty"),
        (.shadowRealm, "Shadow Realm"),
        (.spelljammer, "Spelljammer"),
        (.starterSet, "Starter Set"),
        (.stormKingsThunder, "Storm King's Thunder"),
        (.strangerThings, "Stranger Things"),
        (.strixhaven, "Strixhaven"),
        (.talesFromTheYawningPortal, "Tales from the Yawning Portal"),
        (.thay, "Thay"),
        (.theWildBeyondTheWitchlight, "The Wild Beyond the Witchlight"),
        (.tombOfAnnihilation, "Tomb of Annihilation"),
        (.tyrannyOfDragons, "Tyranny of Dragons"),
        (.vecna, "Vecna"),
        (.waterdeep, "Waterdeep"),
        (.wildemount, "Wildemount"),
        (.worldOfWarcraft, "World of Warcraft"),
    ]

    @Test(arguments: expectedValues)
    func `Raw value`(storyline: Adventure.Storyline, rawValue: String) {
        #expect(storyline.rawValue == rawValue)
        #expect(Adventure.Storyline(rawValue: rawValue) == storyline)
    }

    @Test
    func `All cases have expected values`() {
        #expect(Adventure.Storyline.allCases.count == Self.expectedValues.count)
    }

    @Test(arguments: Adventure.Storyline.allCases)
    func `Encoded as raw value`(storyline: Adventure.Storyline) throws {
        try testCodable(
            json: """
            "\(storyline.rawValue)"
            """,
            value: storyline,
        )
    }

    @Test
    func `Unknown storyline keeps its raw value`() throws {
        try testCodable(
            json: """
            "SpideySense"
            """,
            value: Adventure.Storyline(rawValue: "SpideySense"),
        )
    }
}

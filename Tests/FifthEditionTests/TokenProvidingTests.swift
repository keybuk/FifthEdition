//
//  TokenProvidingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import FifthEdition
import Testing

struct TokenProvidingTokenNameTests {
    @Test
    func `token name`() {
        let creature = Creature(name: "Blink Dog",
                                source: "XMM",
                                type: [.fey],
                                hasToken: true)
        #expect(creature.tokenName == "Blink Dog")
    }

    @Test
    func `tokenName has diacritics removed`() {
        let creature = Creature(name: "Kupalué",
                                source: "ToA",
                                type: [.plant],
                                hasToken: true)
        #expect(creature.tokenName == "Kupalue")
    }

    @Test
    func `tokenName has æ dipthong replaced`() {
        let creature = Creature(name: "Môrgæn",
                                source: "AI",
                                type: [.humanoid],
                                hasToken: true)
        #expect(creature.tokenName == "Morgaen")
    }

    @Test
    func `tokenName has quotes removed`() {
        let creature = Creature(name: "\"The Demogorgon\"",
                                source: "IMR",
                                type: [.giant],
                                hasToken: true)
        #expect(creature.tokenName == "The Demogorgon")
    }

    @Test
    func `tokenName uses name from token`() {
        let creature = Creature(name: "Demilich",
                                source: "WDMM",
                                type: [.undead],
                                hasToken: true,
                                token: CreatureToken(name: "Acererak",
                                                     source: "MM"))
        #expect(creature.tokenName == "Acererak")
    }
}

struct TokenProvidingTokenPathTests {
    @Test
    func `token path`() {
        let creature = Creature(name: "Blink Dog",
                                source: "XMM",
                                type: [.fey],
                                hasToken: true)
        #expect(creature.tokenPath == "bestiary/tokens/XMM/Blink Dog.webp")
    }

    @Test
    func `tokenPath uses tokenName`() {
        let creature = Creature(name: "Kupalué",
                                source: "ToA",
                                type: [.plant],
                                hasToken: true)
        #expect(creature.tokenPath == "bestiary/tokens/ToA/Kupalue.webp")
    }

    @Test
    func `tokenPath uses tokenName from token`() {
        let creature = Creature(name: "Demilich",
                                source: "WDMM",
                                type: [.undead],
                                hasToken: true,
                                token: CreatureToken(name: "Acererak",
                                                     source: "MM"))
        #expect(creature.tokenPath == "bestiary/tokens/MM/Acererak.webp")
    }

    @Test
    func `tokenPath is nil without a token`() {
        #expect(Creature(name: "Blink Dog", source: "XMM").tokenPath == nil)
    }

    @Test
    func `tokenPath of an object uses token without hasToken`() {
        let object = Object(name: "Eldritch Cannon, Flamethrower",
                            source: "TCE",
                            type: .generic,
                            token: CreatureToken(name: "Eldritch Cannon",
                                                 source: "TCE"))
        #expect(object.tokenPath == "objects/tokens/TCE/Eldritch Cannon.webp")
    }

    @Test
    func `tokenPath of a vehicle`() {
        let ship = Vehicle.Ship(name: "Galley", source: "GoS", hasToken: true)
        #expect(ship.tokenPath == "vehicles/tokens/GoS/Galley.webp")
        #expect(Vehicle.ship(ship).tokenPath == "vehicles/tokens/GoS/Galley.webp")
    }

    @Test
    func `tokenPath of a vehicle that is a creature or object is that of a vehicle`() {
        let creature = Creature(name: "Stahlmaster", source: "DD", hasToken: true)
        #expect(Vehicle.creature(creature).tokenPath == "vehicles/tokens/DD/Stahlmaster.webp")

        let object = Object(name: "Apparatus of Kwalish", source: "XDMG", type: .generic, hasToken: true)
        #expect(Vehicle.object(object).tokenPath == "vehicles/tokens/XDMG/Apparatus of Kwalish.webp")
    }

    @Test
    func `Token of a vehicle can be changed`() {
        var vehicle: Vehicle = .ship(.init(name: "Galley", source: "GoS"))
        vehicle.hasToken = true
        vehicle.token = CreatureToken(name: "Keelboat", source: "GoS")
        vehicle.tokenHref = .path("vehicles/tokens/GoS/Keelboat.webp")
        #expect(vehicle == .ship(.init(
            name: "Galley",
            source: "GoS",
            hasToken: true,
            token: CreatureToken(name: "Keelboat", source: "GoS"),
            tokenHref: .path("vehicles/tokens/GoS/Keelboat.webp"),
        )))
    }
}

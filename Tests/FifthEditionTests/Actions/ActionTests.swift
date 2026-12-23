//
//  ActionTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import Testing
@testable import FifthEdition

struct ActionCodableTests {
    static let expectedValues: [(Action, String)] = [
        (.attack, "Attack"),
        (.castASpell, "Cast a Spell"),
        (.dash, "Dash"),
        (.disengage, "Disengage"),
        (.dodge, "Dodge"),
        (.donOrDoffAShield, "Don or Doff a Shield"),
        (.endConcentration, "End Concentration"),
        (.escapeAGrapple, "Escape a Grapple"),
        (.grapple, "Grapple"),
        (.help, "Help"),
        (.hide, "Hide"),
        (.improvisingAnAction, "Improvising an Action"),
        (.influence, "Influence"),
        (.magic, "Magic"),
        (.opportunityAttack, "Opportunity Attack"),
        (.otherActivity, "Other Activity"),
        (.ready, "Ready"),
        (.search, "Search"),
        (.shove, "Shove"),
        (.stabilizeACreature, "Stabilize a Creature"),
        (.study, "Study"),
        (.twoWeaponFighting, "Two-Weapon Fighting"),
        (.useAnObject, "Use an Object"),
        (.utilize, "Utilize"),
    ]

    @Test(arguments: expectedValues)
    func `Raw value`(action: Action, rawValue: String) {
        #expect(action.rawValue == rawValue)
        #expect(Action(rawValue: rawValue) == action)
    }

    @Test
    func `All cases have expected values`() {
        #expect(Action.allCases.count == Self.expectedValues.count)
    }

    @Test(arguments: Action.allCases)
    func `Encoded as raw value`(action: Action) throws {
        try testCodable(
            json: """
            "\(action.rawValue)"
            """,
            value: action,
        )
    }

    @Test
    func `Unknown action keeps its raw value`() throws {
        try testCodable(
            json: """
            "SpideySense"
            """,
            value: Action(rawValue: "SpideySense"),
        )
    }
}

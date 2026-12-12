//
//  SusceptibleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/31/26.
//

@testable import FifthEdition
import Foundation
import Testing

struct ConditionCodableTests {
    @Test(arguments: Condition.allCases)
    func `Condition is encoded as rawValue`(condition: Condition) throws {
        try testCodable(
            json: """
            "\(condition.rawValue)"
            """,
            value: condition,
        )
    }

    @Test
    func `Unknown condition is encoded as rawValue`() throws {
        try testCodable(
            json: """
            "hungry"
            """,
            value: Condition(rawValue: "hungry"),
        )
    }
}

struct ConditionRawRepresentableTests {
    static let expectedValues: [(Condition, String)] = [
        (.blinded, "blinded"),
        (.charmed, "charmed"),
        (.deafened, "deafened"),
        (.exhaustion, "exhaustion"),
        (.frightened, "frightened"),
        (.grappled, "grappled"),
        (.incapacitated, "incapacitated"),
        (.invisible, "invisible"),
        (.paralyzed, "paralyzed"),
        (.petrified, "petrified"),
        (.poisoned, "poisoned"),
        (.prone, "prone"),
        (.restrained, "restrained"),
        (.stunned, "stunned"),
        (.unconscious, "unconscious"),
        (.disease, "disease"),
    ]

    @Test(arguments: expectedValues)
    func `init(rawValue:) sets known case`(condition: Condition, rawValue: String) {
        #expect(Condition(rawValue: rawValue) == condition)
    }

    @Test
    func `init(rawValue:) sets other for unknown case`() {
        #expect(Condition(rawValue: "hungry") == Condition(rawValue: "hungry"))
    }

    @Test(arguments: expectedValues)
    func `rawValue has expected value`(condition: Condition, rawValue: String) {
        #expect(condition.rawValue == rawValue)
    }

    @Test
    func `rawValue has expected value for unknown case`() {
        let condition = Condition(rawValue: "hungry")
        #expect(condition.rawValue == "hungry")
    }
}

struct SusceptibleCodableTests {
    @Test
    func `Condiitional encodes single condition`() throws {
        try testCodable(
            json: """
            "blinded"
            """,
            value: Susceptible.condition(.blinded),
            configuration: .conditionImmunity,
        )
    }

    @Test
    func `Condiitional encodes single unknown condition`() throws {
        try testCodable(
            json: """
            "drunk"
            """,
            value: Susceptible.condition(Condition(rawValue: "drunk")),
            configuration: .conditionImmunity,
        )
    }

    @Test
    func `Condiitional encodes single unknown damage`() throws {
        try testCodable(
            json: """
            "custard"
            """,
            value: Susceptible.damage(Damage(rawValue: "custard")),
            configuration: .damageImmunity,
        )
    }

    @Test
    func `Susceptible encodes special`() throws {
        try testCodable(
            json: """
            {
                "special": "immune to hungry"
            }
            """,
            value: Susceptible.special("immune to hungry"),
            configuration: .conditionImmunity,
        )
    }

    @Test
    func `Susceptible encodes condition immunity as object`() throws {
        try testCodable(
            json: """
            {
                "conditionImmune": [
                    "charmed",
                    "frightened"
                ],
            }
            """,
            value: Susceptible.susceptible([
                .condition(.charmed),
                .condition(.frightened),
            ]),
            configuration: .conditionImmunity,
        )
    }

    @Test
    func `Susceptible encodes damage immunity as object`() throws {
        try testCodable(
            json: """
            {
                "immune": [
                    "bludgeoning",
                    "piercing",
                    "slashing"
                ],
            }
            """,
            value: Susceptible.susceptible([
                .damage(.bludgeoning),
                .damage(.piercing),
                .damage(.slashing),
            ]),
            configuration: .damageImmunity,
        )
    }

    @Test
    func `Susceptible encodes damage resistance as object`() throws {
        try testCodable(
            json: """
            {
                "resist": [
                    "bludgeoning",
                    "piercing",
                    "slashing"
                ],
            }
            """,
            value: Susceptible.susceptible([
                .damage(.bludgeoning),
                .damage(.piercing),
                .damage(.slashing),
            ]),
            configuration: .damageResistance,
        )
    }

    @Test
    func `Susceptible encodes damage vulnerability as object`() throws {
        try testCodable(
            json: """
            {
                "vulnerable": [
                    "bludgeoning",
                    "piercing",
                    "slashing"
                ],
            }
            """,
            value: Susceptible.susceptible([
                .damage(.bludgeoning),
                .damage(.piercing),
                .damage(.slashing),
            ]),
            configuration: .damageVulnerability,
        )
    }

    @Test
    func `Susceptible encodes condition with note as object`() throws {
        try testCodable(
            json: """
            {
                "conditionImmune": [
                    "charmed",
                    "frightened"
                ],
                "note": "while raging",
                "cond": true
            }
            """,
            value: Susceptible.susceptible(
                [
                    .condition(.charmed),
                    .condition(.frightened),
                ],
                note: "while raging",
                isConditional: true,
            ),
            configuration: .conditionImmunity,
        )
    }

    @Test
    func `Susceptible encodes damage with note as object`() throws {
        try testCodable(
            json: """
            {
                "immune": [
                    "bludgeoning",
                    "piercing",
                    "slashing"
                ],
                "note": "from nonmagical attacks that aren't silvered",
                "cond": true
            }
            """,
            value: Susceptible.susceptible(
                [
                    .damage(.bludgeoning),
                    .damage(.piercing),
                    .damage(.slashing),
                ],
                note: "from nonmagical attacks that aren't silvered",
                isConditional: true,
            ),
            configuration: .damageImmunity,
        )
    }

    @Test
    func `Susceptible encodes condition with pre-note`() throws {
        try testCodable(
            json: """
            {
                "conditionImmune": [
                    "blinded",
                    "deafened"
                ],
                "preNote": "While hooded:"
            }
            """,
            value: Susceptible.susceptible([
                .condition(.blinded),
                .condition(.deafened),
            ],
            preNote: "While hooded:"),
            configuration: .conditionImmunity,
        )
    }

    @Test
    func `Susceptible encodes damage with pre-note`() throws {
        try testCodable(
            json: """
            {
                "immune": [
                    "psychic",
                ],
                "preNote": "While wearing tin foil hat:"
            }
            """,
            value: Susceptible.susceptible([
                .damage(.psychic),
            ],
            preNote: "While wearing tin foil hat:"),
            configuration: .damageImmunity,
        )
    }

    @Test
    func `Susceptible encodes recursive condition immunity`() throws {
        try testCodable(
            json: """
            {
                "conditionImmune": [
                    "blinded",
                    "deafened",
                    {
                        "conditionImmune": [
                            "charmed",
                            "frightened"
                        ],
                        "note": "when sight or hearing required",
                        "cond": true
                    }
                ],
                "preNote": "While hooded:"
            }
            """,
            value: Susceptible.susceptible([
                .condition(.blinded),
                .condition(.deafened),
                .susceptible([
                    .condition(.charmed),
                    .condition(.frightened),
                ],
                note: "when sight or hearing required",
                isConditional: true),
            ],
            preNote: "While hooded:"),
            configuration: .conditionImmunity,
        )
    }

    @Test
    func `Susceptible encodes recursive damage immunity`() throws {
        try testCodable(
            json: """
            {
                "immune": [
                    "psychic",
                    {
                        "immune": [
                            "lightning"
                        ],
                        "note": "when grounded",
                        "cond": true
                    }
                ],
                "preNote": "While wearing tin foil hat:"
            }
            """,
            value: Susceptible.susceptible([
                .damage(.psychic),
                .susceptible([
                    .damage(.lightning),
                ],
                note: "when grounded",
                isConditional: true),
            ],
            preNote: "While wearing tin foil hat:"),
            configuration: .damageImmunity,
        )
    }

    @Test
    func `Susceptible encodes recursive damage resistance`() throws {
        try testCodable(
            json: """
            {
                "resist": [
                    "psychic",
                    {
                        "resist": [
                            "lightning"
                        ],
                        "note": "when grounded",
                        "cond": true
                    }
                ],
                "preNote": "While wearing tin foil hat:"
            }
            """,
            value: Susceptible.susceptible([
                .damage(.psychic),
                .susceptible([
                    .damage(.lightning),
                ],
                note: "when grounded",
                isConditional: true),
            ],
            preNote: "While wearing tin foil hat:"),
            configuration: .damageResistance,
        )
    }

    @Test
    func `Susceptible encodes recursive damage vulnerability`() throws {
        try testCodable(
            json: """
            {
                "vulnerable": [
                    "piercing",
                    {
                        "vulnerable": [
                            "psychic"
                        ],
                        "note": "while charmed by the attacker",
                        "cond": true
                    }
                ],
                "note": "from magic weapons wielded by good creatures",
                "cond": true
            }
            """,
            value: Susceptible.susceptible(
                [
                    .damage(.piercing),
                    .susceptible([
                        .damage(.psychic),
                    ],
                    note: "while charmed by the attacker",
                    isConditional: true),
                ],
                note: "from magic weapons wielded by good creatures",
                isConditional: true,
            ),
            configuration: .damageVulnerability,
        )
    }
}

struct SusceptibleComparableTests {
    @Test
    func `damage(:_) compare by value`() {
        #expect(Susceptible.damage(.psychic) < Susceptible.damage(.radiant))
    }

    @Test
    func `condition(:_) compare by value`() {
        #expect(Susceptible.condition(.charmed) < Susceptible.condition(.frightened))
    }

    @Test
    func `damage(:_) compares less than condition(_:)`() {
        #expect(Susceptible.damage(.psychic) < Susceptible.condition(.frightened))
    }

    @Test
    func `susceptible(:_) compare by value`() {
        #expect(Susceptible.susceptible([.damage(.psychic)]) < Susceptible
            .susceptible([.condition(.frightened)]))
    }

    @Test
    func `special(:_) compare by value`() {
        #expect(Susceptible.special("a") < Susceptible.special("b"))
    }

    @Test
    func `damage(:_) compares less than special(_:)`() {
        #expect(Susceptible.damage(.psychic) < Susceptible.special("a"))
    }

    @Test
    func `condition(:_) compares less than special(_:)`() {
        #expect(Susceptible.condition(.charmed) < Susceptible.special("a"))
    }

    @Test
    func `susceptible(:_) compares less than special(_:)`() {
        #expect(Susceptible.susceptible([.damage(.psychic)]) < Susceptible.special("a"))
    }
}

struct DamageCodableTests {
    @Test(arguments: Damage.allCases)
    func `Damage is encoded as rawValue`(damage: Damage) throws {
        try testCodable(
            json: """
            "\(damage.rawValue)"
            """,
            value: damage,
        )
    }

    @Test
    func `Unknown condition is encoded as rawValue`() throws {
        try testCodable(
            json: """
            "custard"
            """,
            value: Damage(rawValue: "custard"),
        )
    }
}

struct DamageRawRepresentableTests {
    static let expectedValues: [(Damage, String)] = [
        (.acid, "acid"),
        (.bludgeoning, "bludgeoning"),
        (.cold, "cold"),
        (.fire, "fire"),
        (.force, "force"),
        (.lightning, "lightning"),
        (.necrotic, "necrotic"),
        (.piercing, "piercing"),
        (.poison, "poison"),
        (.psychic, "psychic"),
        (.radiant, "radiant"),
        (.slashing, "slashing"),
        (.thunder, "thunder"),
    ]

    @Test(arguments: expectedValues)
    func `init(rawValue:) sets known case`(damage: Damage, rawValue: String) {
        #expect(Damage(rawValue: rawValue) == damage)
    }

    @Test
    func `init(rawValue:) sets other for unknown case`() {
        #expect(Damage(rawValue: "custard") == Damage(rawValue: "custard"))
    }

    @Test(arguments: expectedValues)
    func `rawValue has expected value`(damage: Damage, rawValue: String) {
        #expect(damage.rawValue == rawValue)
    }

    @Test
    func `rawValue has expected value for unknown case`() {
        let damage = Damage(rawValue: "custard")
        #expect(damage.rawValue == "custard")
    }
}

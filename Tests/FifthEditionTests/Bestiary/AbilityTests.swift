//
//  AbilityTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/26/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct AbilityAbbreviationTests {
    @Test(arguments: [
        (Ability.strength, "str"),
        (Ability.dexterity, "dex"),
        (Ability.constitution, "con"),
        (Ability.intelligence, "int"),
        (Ability.wisdom, "wis"),
        (Ability.charisma, "cha"),
    ])
    func `Ability has three-letter abbreviation`(ability: Ability, abbreviation: String) {
        #expect(ability.abbreviation == abbreviation)
        #expect(Ability(abbreviation: abbreviation) == ability)
    }

    @Test(arguments: ["", "st", "strength", "STR", "luc"])
    func `Unknown abbreviation is not an ability`(abbreviation: String) {
        #expect(Ability(abbreviation: abbreviation) == nil)
    }
}

struct AbilityCodableTests {
    @Test(arguments: Ability.allCases)
    func `Ability encodes rawValue`(ability: Ability) throws {
        try testCodable(
            json: """
            "\(ability.rawValue)"
            """,
            value: ability,
        )
    }

    @Test
    func `Ability as an abbreviation`() throws {
        try testCodable(
            json: """
            "dex"
            """,
            value: Ability.dexterity,
            configuration: .abbreviated,
        )
    }

    @Test
    func `Unknown abbreviation`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Ability.self, from: Data("""
            "luc"
            """.utf8), configuration: .abbreviated)
        }
    }
}

struct AbilityCodingKeyTests {
    @Test(arguments: Ability.allCases)
    func `Ability encodes dictionary key using first three characters`(ability: Ability) throws {
        try testCodable(
            json: """
            {
                "\(ability.rawValue.prefix(3))": 42
            }
            """,
            value: [
                ability: 42,
            ],
        )
    }
}

struct AbilityComparableTests {
    @Test(arguments: zip(Ability.allCases, Ability.allCases.dropFirst()))
    func `Ability smaller than next`(a: Ability, b: Ability) {
        #expect(a < b)
    }

    static let ordered: [Ability] = [
        .strength,
        .dexterity,
        .constitution,
        .intelligence,
        .wisdom,
        .charisma,
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: Ability) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: Ability),
        rhs: (offset: Int, element: Ability),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: Ability) {
        for b in Self.ordered where a < b {
            for c in Self.ordered where b < c {
                #expect(a < c, "\(a) < \(b) < \(c)")
            }
        }
    }

    @Test
    func `Sorting gives the same order regardless of initial order`() {
        #expect(Self.ordered.reversed().sorted() == Self.ordered)
    }
}

struct AbilityFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: Ability.allCases)
    func `ability() formats capitalized rawValue`(ability: Ability) {
        let formatter = Ability.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(ability)
        #expect(formatted == ability.rawValue.capitalized(with: Self.locale))

        let attributed = formatter.attributed.format(ability)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.ability == ability)
    }

    @Test(arguments: Ability.allCases)
    func `ability() capitalizes rawValue in English for other locales`(ability: Ability) {
        let formatter = Ability.FormatStyle().locale(Locale(identifier: "tr_TR"))
        let formatted = formatter.format(ability)
        #expect(formatted == ability.rawValue.capitalized)

        let attributed = formatter.attributed.format(ability)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.ability == ability)
    }

    @Test(arguments: Ability.allCases)
    func `ability(case:) uppercases rawValue in English for other locales`(ability: Ability) {
        let formatter = Ability.FormatStyle(case: .uppercased).locale(Locale(identifier: "tr_TR"))
        let formatted = formatter.format(ability)
        #expect(formatted == ability.rawValue.uppercased())

        let attributed = formatter.attributed.format(ability)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.ability == ability)
    }

    @Test(arguments: Ability.allCases)
    func `ability(case:) formats lowercased rawValue`(ability: Ability) {
        let formatter = Ability.FormatStyle(case: .lowercased).locale(Self.locale)
        let formatted = formatter.format(ability)
        #expect(formatted == ability.rawValue.lowercased(with: Self.locale))

        let attributed = formatter.attributed.format(ability)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.ability == ability)
    }

    @Test(arguments: Ability.allCases)
    func `ability(case:) formats uppercased rawValue`(ability: Ability) {
        let formatter = Ability.FormatStyle(case: .uppercased).locale(Self.locale)
        let formatted = formatter.format(ability)
        #expect(formatted == ability.rawValue.uppercased(with: Self.locale))

        let attributed = formatter.attributed.format(ability)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.ability == ability)
    }

    @Test(arguments: Ability.allCases)
    func `ability(width:) formats capitalized name in short form`(ability: Ability) {
        let formatter = Ability.FormatStyle(width: .short).locale(Self.locale)
        let formatted = formatter.format(ability)
        #expect(formatted == ability.rawValue.prefix(3).capitalized(with: Self.locale))

        let attributed = formatter.attributed.format(ability)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.ability == ability)
    }

    @Test(arguments: Ability.allCases)
    func `ability(case:width:) formats lowercased name in short form`(ability: Ability) {
        let formatter = Ability.FormatStyle(case: .lowercased, width: .short).locale(Self.locale)
        let formatted = formatter.format(ability)
        #expect(formatted == ability.rawValue.prefix(3).lowercased(with: Self.locale))

        let attributed = formatter.attributed.format(ability)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.ability == ability)
    }

    @Test(arguments: Ability.allCases)
    func `ability(case:width:) formats uppercased name in short form`(ability: Ability) {
        let formatter = Ability.FormatStyle(case: .uppercased, width: .short).locale(Self.locale)
        let formatted = formatter.format(ability)
        #expect(formatted == ability.rawValue.prefix(3).uppercased(with: Self.locale))

        let attributed = formatter.attributed.format(ability)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.ability == ability)
    }
}

struct AbilityGroupTests {
    static let expectedGroups: [Ability.Group: [Ability]] = [
        .physical: [.strength, .dexterity, .constitution],
        .mental: [.intelligence, .wisdom, .charisma],
    ]

    @Test(arguments: expectedGroups)
    func `group has expected value`(group: Ability.Group, abilities: [Ability]) {
        #expect(abilities.allSatisfy { $0.group == group })
    }
}

struct AbilityListFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `abilities() lists abilities in order`() {
        let abilities: Set<Ability> = [.wisdom, .intelligence]
        let formatted = abilities.formatted(.abilities().locale(Self.locale))
        #expect(formatted == "Intelligence and Wisdom")

        let attributed = abilities.formatted(.abilities().attributed.locale(Self.locale))
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.runs.compactMap(\.ability) == [.intelligence, .wisdom])
    }

    @Test
    func `abilities() of one ability is its name`() {
        #expect([Ability.charisma].formatted(.abilities().locale(Self.locale)) == "Charisma")
    }

    @Test
    func `abilities(type:) lists alternatives`() {
        let abilities: Set<Ability> = [.dexterity, .strength, .constitution]
        let formatted = abilities.formatted(.abilities(type: .or).locale(Self.locale))
        #expect(formatted == "Strength, Dexterity, or Constitution")
    }

    @Test
    func `abilities(width:) separates abilities with commas`() {
        let abilities: Set<Ability> = [.wisdom, .intelligence]
        let formatted = abilities.formatted(.abilities(width: .narrow).locale(Self.locale))
        #expect(formatted == "Intelligence, Wisdom")
    }

    @Test
    func `abilities(memberStyle:) formats abilities with style`() {
        let abilities: Set<Ability> = [.wisdom, .intelligence]
        let formatted = abilities.formatted(.abilities(memberStyle: .ability(width: .short)).locale(Self.locale))
        #expect(formatted == "Int and Wis")
    }
}

struct AbilityModifierCodableTests {
    @Test
    func `Ability modifier encodes as string with sign`() throws {
        try testCodable(
            json: """
            "+5"
            """,
            value: AbilityModifier.modifier(5),
        )
    }

    @Test
    func `Negative ability modifier encodes as string with sign`() throws {
        try testCodable(
            json: """
            "-5"
            """,
            value: AbilityModifier.modifier(-5),
        )
    }

    @Test
    func `Large ability modifier encodes as string without grouping`() throws {
        try testCodable(
            json: """
            "+1000"
            """,
            value: AbilityModifier.modifier(1000),
        )
    }

    @Test
    func `Special ability modifier is encoded as string`() throws {
        try testCodable(
            json: """
            "same as player"
            """,
            value: AbilityModifier.special("same as player"),
        )
    }
}

struct AbilityModifierComparableTests {
    @Test
    func `modifier(:_) compare by value`() {
        #expect(AbilityModifier.modifier(2) < AbilityModifier.modifier(4))
    }

    @Test
    func `special(:_) compare by value`() {
        #expect(AbilityModifier.special("a") < AbilityModifier.special("b"))
    }

    @Test
    func `modifier(:_) compares less than special(:_)`() {
        #expect(AbilityModifier.modifier(2) < AbilityModifier.special("1"))
    }

    static let ordered: [AbilityModifier] = [
        .modifier(-1),
        .modifier(0),
        .modifier(2),
        .modifier(4),
        .special("a"),
        .special("b"),
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: AbilityModifier) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: AbilityModifier),
        rhs: (offset: Int, element: AbilityModifier),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: AbilityModifier) {
        for b in Self.ordered where a < b {
            for c in Self.ordered where b < c {
                #expect(a < c, "\(a) < \(b) < \(c)")
            }
        }
    }

    @Test
    func `Sorting gives the same order regardless of initial order`() {
        #expect(Self.ordered.reversed().sorted() == Self.ordered)
    }
}

struct AbilityModifierDescriptionTests {
    @Test
    func `description returns positive modifier with sign`() {
        let abilityModifier = AbilityModifier.modifier(5)
        #expect(String(describing: abilityModifier) == "+5")
    }

    @Test
    func `description returns zero modifier with sign`() {
        let abilityModifier = AbilityModifier.modifier(0)
        #expect(String(describing: abilityModifier) == "+0")
    }

    @Test
    func `description returns negative modifier with sign`() {
        let abilityModifier = AbilityModifier.modifier(-5)
        #expect(String(describing: abilityModifier) == (-5).formatted(.number))
    }

    @Test
    func `description returns formats special`() {
        let abilityModifier = AbilityModifier.special("same as player")
        #expect(String(describing: abilityModifier) == "same as player")
    }
}

struct AbilityModifierFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `abilityModifier() formats positive modifier with sign`() {
        let abilityModifier = AbilityModifier.modifier(5)

        let formatter = AbilityModifier.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(abilityModifier)
        #expect(formatted == "+5")

        let attributed = formatter.attributed.format(abilityModifier)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.abilityModifier == abilityModifier)
    }

    @Test
    func `abilityModifier(roll:) sets the roll on the attributed text`() {
        let abilityModifier = AbilityModifier.modifier(5)
        let roll = MarkupRoll.initiative(abilityModifier)

        let formatter = AbilityModifier.FormatStyle.abilityModifier(roll: roll).locale(Self.locale)
        let formatted = formatter.format(abilityModifier)
        #expect(formatted == "+5")

        let attributed = formatter.attributed.format(abilityModifier)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.roll == roll)
    }

    @Test
    func `abilityModifier(roll:) sets no roll for special`() {
        let abilityModifier = AbilityModifier.special("see below")
        let formatter = AbilityModifier.FormatStyle.abilityModifier(roll: .initiative(abilityModifier))

        let attributed = formatter.locale(Self.locale).attributed.format(abilityModifier)
        #expect(attributed.roll == nil)
    }

    @Test
    func `abilityModifier() sets no roll`() {
        let attributed = AbilityModifier.FormatStyle().locale(Self.locale).attributed.format(5)
        #expect(attributed.roll == nil)
    }

    @Test
    func `abilityModifier() formats zero modifier with sign`() {
        let abilityModifier = AbilityModifier.modifier(0)

        let formatter = AbilityModifier.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(abilityModifier)
        #expect(formatted == "+0")

        let attributed = formatter.attributed.format(abilityModifier)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.abilityModifier == abilityModifier)
    }

    @Test
    func `abilityModifier() formats negative modifier with sign`() {
        let abilityModifier = AbilityModifier.modifier(-5)

        let formatter = AbilityModifier.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(abilityModifier)
        #expect(formatted == "-5")

        let attributed = formatter.attributed.format(abilityModifier)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.abilityModifier == abilityModifier)
    }

    @Test
    func `abilityModifier() formats special`() {
        let abilityModifier = AbilityModifier.special("same as player")

        let formatter = AbilityModifier.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(abilityModifier)
        #expect(formatted == "same as player")

        let attributed = formatter.attributed.format(abilityModifier)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.abilityModifier == abilityModifier)
    }
}

struct AbilityModifierInitTests {
    static let expectedModifiers = [
        (0, -5),
        (1, -5),
        (2, -4),
        (3, -4),
        (4, -3),
        (5, -3),
        (6, -2),
        (7, -2),
        (8, -1),
        (9, -1),
        (10, 0),
        (11, 0),
        (12, 1),
        (13, 1),
        (14, 2),
        (15, 2),
        (16, 3),
        (17, 3),
        (18, 4),
        (19, 4),
        (20, 5),
        (21, 5),
        (22, 6),
        (23, 6),
        (24, 7),
        (25, 7),
        (26, 8),
        (27, 8),
        (28, 9),
        (29, 9),
        (30, 10),
    ]

    @Test
    func `init(integerValue:) sets modifier`() {
        let abilityModifier: AbilityModifier = 5
        #expect(abilityModifier == .modifier(5))
    }

    @Test
    func `init(stringValue:) sets special`() {
        let abilityModifier: AbilityModifier = "same as player"
        #expect(abilityModifier == .special("same as player"))
    }

    @Test(arguments: expectedModifiers)
    func `init?(_:) returns expected modifier for score`(score: Int, expectedModifier: Int) {
        let abilityScore = AbilityScore.score(score)
        let abilityModifier = AbilityModifier(abilityScore)
        #expect(abilityModifier == .modifier(expectedModifier))
    }

    @Test
    func `init?(_:) returns nil for special`() {
        let abilityModifier = AbilityModifier(.special("same as player"))
        #expect(abilityModifier == nil)
    }
}

struct AbilityScoreCodableTests {
    @Test
    func `Ability score is encoded as integer`() throws {
        try testCodable(
            json: """
            16
            """,
            value: AbilityScore.score(16),
        )
    }

    @Test
    func `Special ability score is encoded as object`() throws {
        try testCodable(
            json: """
            {
                "special": "same as player"
            }
            """,
            value: AbilityScore.special("same as player"),
        )
    }
}

struct AbilityScoreComparableTests {
    @Test
    func `score(:_) compare by value`() {
        #expect(AbilityScore.score(15) < AbilityScore.score(20))
    }

    @Test
    func `special(:_) compare by value`() {
        #expect(AbilityScore.special("a") < AbilityScore.special("b"))
    }

    @Test
    func `score(:_) compares less than special(:_)`() {
        #expect(AbilityScore.score(12) < AbilityScore.special("12"))
    }

    static let ordered: [AbilityScore] = [
        .score(1),
        .score(10),
        .score(15),
        .score(20),
        .special("a"),
        .special("b"),
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: AbilityScore) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: AbilityScore),
        rhs: (offset: Int, element: AbilityScore),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: AbilityScore) {
        for b in Self.ordered where a < b {
            for c in Self.ordered where b < c {
                #expect(a < c, "\(a) < \(b) < \(c)")
            }
        }
    }

    @Test
    func `Sorting gives the same order regardless of initial order`() {
        #expect(Self.ordered.reversed().sorted() == Self.ordered)
    }
}

struct AbilityScoreDescriptionTests {
    @Test
    func `description returns score`() {
        let abilityScore = AbilityScore.score(15)
        #expect(String(describing: abilityScore) == "15")
    }

    @Test
    func `description returns special`() {
        let abilityScore = AbilityScore.special("same as player")
        #expect(String(describing: abilityScore) == "same as player")
    }
}

struct AbilityScoreFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `abilityScore() formats score`() {
        let abilityScore = AbilityScore.score(15)

        let formatter = AbilityScore.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(abilityScore)
        #expect(formatted == "15")

        let attributed = formatter.attributed.format(abilityScore)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.abilityScore == abilityScore)
    }

    @Test
    func `abilityScore() formats special`() {
        let abilityScore = AbilityScore.special("same as player")

        let formatter = AbilityScore.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(abilityScore)
        #expect(formatted == "same as player")

        let attributed = formatter.attributed.format(abilityScore)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.abilityScore == abilityScore)
    }
}

struct AbilityScoreInitTests {
    @Test
    func `init(integerLiteral:) sets score`() {
        let abilityScore: AbilityScore = 15
        #expect(abilityScore == .score(15))
    }

    @Test
    func `init(stringLiteral:) sets special`() {
        let abilityScore: AbilityScore = "same as player"
        #expect(abilityScore == .special("same as player"))
    }
}

struct AbilityScoreSpecialTests {
    @Test
    func `isSpecial is true for special`() {
        let score = AbilityScore.special("equal to your Wisdom score")
        #expect(score.isSpecial)
    }

    @Test
    func `isSpecial is false for score`() {
        let score = AbilityScore.score(16)
        #expect(!score.isSpecial)
    }
}

struct AdvantageCodableTests {
    static let expectedCoding: [(Advantage, String)] = [
        (.advantage, "adv"),
        (.disadvantage, "dis"),
    ]

    @Test(arguments: expectedCoding)
    func `Advantage encodes as string`(advantage: Advantage, codingValue: String) throws {
        try testCodable(
            json: """
            "\(codingValue)"
            """,
            value: advantage,
        )
    }
}

struct InitiativeCodableTests {
    @Test
    func `Initiative encodes as modifier`() throws {
        try testCodable(
            json: """
            5
            """,
            value: Initiative.modifier(5),
        )
    }

    @Test
    func `Initiative encodes modifier in object`() throws {
        try testCodable(
            json: """
            {
                "initiative": 5
            }
            """,
            value: Initiative.modifier(5),
            encodedJson: """
            5
            """,
        )
    }

    @Test
    func `Initiative encodes proficiency in object`() throws {
        try testCodable(
            json: """
            {
                "proficiency": 1
            }
            """,
            value: Initiative.proficiency(.proficient),
        )
    }

    @Test
    func `Initiative encodes expertise in object`() throws {
        try testCodable(
            json: """
            {
                "proficiency": 2
            }
            """,
            value: Initiative.proficiency(.expertise),
        )
    }

    @Test
    func `Initiative encodes advantage in object`() throws {
        try testCodable(
            json: """
            {
                "advantageMode": "adv"
            }
            """,
            value: Initiative.advantage(.advantage),
        )
    }

    @Test
    func `Initiative encodes disadvantage in object`() throws {
        try testCodable(
            json: """
            {
                "advantageMode": "dis"
            }
            """,
            value: Initiative.advantage(.disadvantage),
        )
    }

    @Test
    func `init(from:) throws error if multiple fields in object`() {
        let json = """
        {
            "initiative": 5,
            "proficiency": 1
        }
        """
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Initiative.self, from: #require(json.data(using: .utf8)))
        }
    }
}

struct InitiativeInitTests {
    @Test
    func `init(integerLiteral:) sets modifier`() {
        let initiative: Initiative = 5
        #expect(initiative == .modifier(5))
    }
}

struct PassiveCodableTests {
    @Test
    func `Passive encodes passive`() throws {
        try testCodable(
            json: """
            15
            """,
            value: Passive.passive(15),
        )
    }

    @Test
    func `Special passive is encoded as string`() throws {
        try testCodable(
            json: """
            "same as player"
            """,
            value: Passive.special("same as player"),
        )
    }
}

struct PassiveComparableTests {
    @Test
    func `passive(:_) compare by value`() {
        #expect(Passive.passive(10) < Passive.passive(15))
    }

    @Test
    func `special(:_) compare by value`() {
        #expect(Passive.special("a") < Passive.special("b"))
    }

    @Test
    func `passive(:_) compares less than special(:_)`() {
        #expect(Passive.passive(15) < Passive.special("10"))
    }

    static let ordered: [Passive] = [
        .passive(5),
        .passive(10),
        .passive(15),
        .special("a"),
        .special("b"),
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: Passive) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: Passive),
        rhs: (offset: Int, element: Passive),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: Passive) {
        for b in Self.ordered where a < b {
            for c in Self.ordered where b < c {
                #expect(a < c, "\(a) < \(b) < \(c)")
            }
        }
    }

    @Test
    func `Sorting gives the same order regardless of initial order`() {
        #expect(Self.ordered.reversed().sorted() == Self.ordered)
    }
}

struct PassiveDescriptionTests {
    @Test
    func `description returns passive`() {
        let passive = Passive.passive(15)
        #expect(String(describing: passive) == "15")
    }

    @Test
    func `description returns special`() {
        let passive = Passive.special("same as player")
        #expect(String(describing: passive) == "same as player")
    }
}

struct PassiveFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `passive() formats passive`() {
        let passive = Passive.passive(15)

        let formatter = Passive.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(passive)
        #expect(formatted == "15")

        let attributed = formatter.attributed.format(passive)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.passive == passive)
    }

    @Test
    func `passive() formats special`() {
        let passive = Passive.special("same as player")

        let formatter = Passive.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(passive)
        #expect(formatted == "same as player")

        let attributed = formatter.attributed.format(passive)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.passive == passive)
    }
}

struct PassiveInitTests {
    @Test
    func `init(integerValue:) sets modifier`() {
        let passive: Passive = 15
        #expect(passive == .passive(15))
    }

    @Test
    func `init(stringValue:) sets special`() {
        let passive: Passive = "same as player"
        #expect(passive == .special("same as player"))
    }

    @Test(arguments: -5...20)
    func `init?(_:) returns expected passive score for modifier`(modifier: Int) {
        let abilityModifier = AbilityModifier.modifier(modifier)
        let passive = Passive(abilityModifier)
        #expect(passive == .passive(10 + modifier))
    }

    @Test(arguments: -5...20)
    func `init?(_:) returns expected passive score for modifier with advantage`(modifier: Int) {
        let abilityModifier = AbilityModifier.modifier(modifier)
        let passive = Passive(abilityModifier, advantage: .advantage)
        #expect(passive == .passive(10 + modifier + 5))
    }

    @Test(arguments: -5...20)
    func `init?(_:) returns expected passive score for modifier with disadvantage`(modifier: Int) {
        let abilityModifier = AbilityModifier.modifier(modifier)
        let passive = Passive(abilityModifier, advantage: .disadvantage)
        #expect(passive == .passive(10 + modifier - 5))
    }
}

struct ProficiencyCodableTests {
    @Test(arguments: Proficiency.allCases)
    func `Proficiency encodes rawValue`(proficiency: Proficiency) throws {
        try testCodable(
            json: """
            \(proficiency.rawValue)
            """,
            value: proficiency,
        )
    }
}

struct SkillAbilityTests {
    static let expectedAbilities: [(Ability, Set<Skill>)] = [
        (.strength, [.athletics]),
        (.dexterity, [.acrobatics, .sleightOfHand, .stealth]),
        (.constitution, []),
        (.intelligence, [.arcana, .history, .investigation, .nature, .religion]),
        (.wisdom, [.animalHandling, .insight, .medicine, .perception, .survival]),
        (.charisma, [.deception, .intimidation, .performance, .persuasion]),
    ]

    @Test(arguments: expectedAbilities)
    func `ability has expected value`(ability: Ability, skills: Set<Skill>) {
        #expect(skills.allSatisfy { $0.ability == ability })
    }
}

struct SkillCodableTests {
    @Test(arguments: Skill.allCases)
    func `Skill encodes rawValue`(skill: Skill) throws {
        try testCodable(
            json: """
            "\(skill.rawValue)"
            """,
            value: skill,
        )
    }
}

struct SkillCodingKeyTests {
    @Test(arguments: Skill.allCases)
    func `Skill encodes rawValue as dictionary key`(skill: Skill) throws {
        try testCodable(
            json: """
            {
                "\(skill.rawValue)": 42
            }
            """,
            value: [
                skill: 42,
            ],
        )
    }
}

struct SkillFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    /// Returns the name of a skill as 2024 stat blocks print it.
    static func titleCasedName(of skill: Skill) -> String {
        if skill == .sleightOfHand { "Sleight of Hand" } else { skill.rawValue.capitalized }
    }

    @Test(arguments: Skill.allCases)
    func `skill() formats title-cased name`(skill: Skill) {
        let formatter = Skill.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(skill)
        #expect(formatted == Self.titleCasedName(of: skill))

        let attributed = formatter.attributed.format(skill)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.skill == skill)
    }

    @Test(arguments: Skill.allCases)
    func `skill() title-cases name in English for other locales`(skill: Skill) {
        let formatter = Skill.FormatStyle().locale(Locale(identifier: "tr_TR"))
        let formatted = formatter.format(skill)
        #expect(formatted == Self.titleCasedName(of: skill))

        let attributed = formatter.attributed.format(skill)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.skill == skill)
    }

    @Test(arguments: Skill.allCases)
    func `skill(case:) formats lowercased name`(skill: Skill) {
        let formatter = Skill.FormatStyle(case: .lowercased).locale(Self.locale)
        let formatted = formatter.format(skill)
        #expect(formatted == skill.rawValue.lowercased(with: Self.locale))

        let attributed = formatter.attributed.format(skill)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.skill == skill)
    }
}

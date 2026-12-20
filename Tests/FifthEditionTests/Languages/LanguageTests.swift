//
//  LanguageTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/19/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct LanguageCodableTests {
    @Test(arguments: Language.allCases)
    func `Language is encoded as rawValue`(language: Language) throws {
        try testCodable(
            json: """
            "\(language.rawValue)"
            """,
            value: language,
        )
    }

    @Test
    func `Unknown language is encoded as rawValue`() throws {
        try testCodable(
            json: """
            "klingon"
            """,
            value: Language(rawValue: "klingon"),
        )
    }
}

struct LanguageFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: Language.allCases)
    func `language() formats capitalized name`(language: Language) {
        let formatter = Language.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(language)
        #expect(formatted == language.rawValue.capitalized(with: Self.locale))

        let attributed = formatter.attributed.format(language)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.language == language)
    }

    @Test(arguments: Language.allCases)
    func `language() capitalizes name in English for other locales`(language: Language) {
        let formatter = Language.FormatStyle().locale(Locale(identifier: "tr_TR"))
        let formatted = formatter.format(language)
        #expect(formatted == language.rawValue.capitalized)

        let attributed = formatter.attributed.format(language)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.language == language)
    }

    @Test(arguments: Language.allCases)
    func `language(case:) formats lowercased name`(language: Language) {
        let formatter = Language.FormatStyle(case: .lowercased).locale(Self.locale)
        let formatted = formatter.format(language)
        #expect(formatted == language.rawValue.lowercased(with: Self.locale))

        let attributed = formatter.attributed.format(language)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.language == language)
    }

    @Test(arguments: Language.FormatStyle.Case.allCases)
    func `language(case:) formats unknown name as written`(case: Language.FormatStyle.Case) {
        let language = Language(rawValue: "tlhIngan Hol")

        let formatter = Language.FormatStyle(case: `case`).locale(Self.locale)
        let formatted = formatter.format(language)
        #expect(formatted == "tlhIngan Hol")

        let attributed = formatter.attributed.format(language)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.language == language)
    }
}

struct LanguageRawRepresentableTests {
    static let expectedValues: [(Language, String)] = [
        (.all, "all"),
        (.aarakocra, "aarakocra"),
        (.aartuk, "aartuk"),
        (.abyssal, "abyssal"),
        (.aquan, "aquan"),
        (.auran, "auran"),
        (.blinkDog, "blink dog"),
        (.bothii, "bothii"),
        (.bullywug, "bullywug"),
        (.celestial, "celestial"),
        (.common, "common"),
        (.commonSignLanguage, "common sign language"),
        (.deepCrow, "deep crow"),
        (.deepSpeech, "deep speech"),
        (.demodand, "demodand"),
        (.dohwar, "dohwar"),
        (.draconic, "draconic"),
        (.druidic, "druidic"),
        (.dwarvish, "dwarvish"),
        (.elvish, "elvish"),
        (.endspeech, "endspeech"),
        (.formian, "formian"),
        (.giant, "giant"),
        (.giantEagle, "giant eagle"),
        (.giantElk, "giant elk"),
        (.giantOwl, "giant owl"),
        (.gibberling, "gibberling"),
        (.gith, "gith"),
        (.gnoll, "gnoll"),
        (.gnomish, "gnomish"),
        (.goblin, "goblin"),
        (.grell, "grell"),
        (.grung, "grung"),
        (.hadozee, "hadozee"),
        (.halfling, "halfling"),
        (.homarid, "homarid"),
        (.hookHorror, "hook horror"),
        (.iceToad, "ice toad"),
        (.ignan, "ignan"),
        (.infernal, "infernal"),
        (.ixitxachitl, "ixitxachitl"),
        (.kenderspeak, "kenderspeak"),
        (.kraul, "kraul"),
        (.kruthik, "kruthik"),
        (.leonin, "leonin"),
        (.maelephant, "maelephant"),
        (.merfolk, "merfolk"),
        (.modron, "modron"),
        (.netherese, "netherese"),
        (.orc, "orc"),
        (.otyugh, "otyugh"),
        (.primordial, "primordial"),
        (.primordialAquan, "primordial (aquan)"),
        (.primordialAuran, "primordial (auran)"),
        (.primordialIgnan, "primordial (ignan)"),
        (.primordialTerran, "primordial (terran)"),
        (.quori, "quori"),
        (.sahuagin, "sahuagin"),
        (.skitterwidget, "skitterwidget"),
        (.slaad, "slaad"),
        (.solamnic, "solamnic"),
        (.sphinx, "sphinx"),
        (.sylvan, "sylvan"),
        (.tasloi, "tasloi"),
        (.terran, "terran"),
        (.thayan, "thayan"),
        (.thievesCant, "thieves' cant"),
        (.thriKreen, "thri-kreen"),
        (.tletlahtolli, "tletlahtolli"),
        (.tlincalli, "tlincalli"),
        (.troglodyte, "troglodyte"),
        (.umberHulk, "umber hulk"),
        (.undercommon, "undercommon"),
        (.vegepygmy, "vegepygmy"),
        (.winterWolf, "winter wolf"),
        (.worg, "worg"),
        (.yeti, "yeti"),
        (.yikaria, "yikaria"),
        (.ziklight, "ziklight"),
    ]

    @Test(arguments: expectedValues)
    func `init(rawValue:) sets known case`(language: Language, rawValue: String) {
        #expect(Language(rawValue: rawValue) == language)
    }

    @Test
    func `init(rawValue:) sets other for unknown case`() {
        #expect(Language(rawValue: "klingon") == Language(rawValue: "klingon"))
    }

    @Test(arguments: expectedValues)
    func `rawValue has expected value`(language: Language, rawValue: String) {
        #expect(language.rawValue == rawValue)
    }

    @Test
    func `rawValue has expected value for unknown case`() {
        let language = Language(rawValue: "klingon")
        #expect(language.rawValue == "klingon")
    }
}

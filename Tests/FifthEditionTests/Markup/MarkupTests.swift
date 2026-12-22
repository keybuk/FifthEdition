//
//  MarkupTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/12/26.
//

import Foundation
import Testing
@testable import FifthEdition

/// Parses markup using a fixed locale, so that the text generated for tags is the same wherever the tests run.
private func parse(_ markup: String) throws -> AttributedString {
    try AttributedString(markup: markup, locale: Locale(identifier: "en_US"))
}

/// Splits markup into its top-level tags, and the text between them.
private func split(_ markup: String) -> [MarkupParser.Part] {
    MarkupParser(locale: Locale(identifier: "en_US")).split(markup)
}

/// Splits the text of a tag into its arguments.
private func arguments(_ text: String) -> [String] {
    MarkupParser.Arguments(text).values
}

struct MarkupAttributeTests {
    /// Returns the text of each run of the string, for comparing to where attributes are expected to change.
    static func runTexts(_ string: AttributedString) -> [String] {
        string.runs.map { String(string[$0.range].characters) }
    }

    @Test
    func `plain text has no attributes`() throws {
        let string = try parse("Just some text.")
        #expect(string == AttributedString("Just some text."))
    }

    @Test
    func `bold`() throws {
        let string = try parse("a {@b bold} word")
        var expected = AttributedString("a ")
        var bold = AttributedString("bold")
        bold.inlinePresentationIntent = .stronglyEmphasized
        expected += bold
        expected += AttributedString(" word")
        #expect(string == expected)
    }

    @Test
    func `italic`() throws {
        let string = try parse("{@i italic}")
        #expect(string.inlinePresentationIntent == .emphasized)
    }

    @Test
    func `strikethrough`() throws {
        let string = try parse("{@s strike}")
        #expect(string.inlinePresentationIntent == .strikethrough)
        #expect(string.textStyle == nil)
    }

    @Test
    func `double strikethrough`() throws {
        let string = try parse("{@s2 strike}")
        #expect(string.inlinePresentationIntent == .strikethrough)
        #expect(string.textStyle == .doubleStrikethrough)
    }

    @Test
    func `code`() throws {
        let string = try parse("{@code code}")
        #expect(string.inlinePresentationIntent == .code)
    }

    static let expectedTextStyles: [(String, MarkupTextStyle)] = [
        ("{@u text}", .underline),
        ("{@u2 text}", .doubleUnderline),
        ("{@sup text}", .superscript),
        ("{@sub text}", .subscript),
        ("{@kbd text}", .keyboard),
        ("{@highlight text}", .highlight),
        ("{@note text}", .note),
        ("{@comic text}", .comic),
        ("{@comicH1 text}", [.comic, .comicHeading1]),
        ("{@comicH2 text}", [.comic, .comicHeading2]),
        ("{@comicH3 text}", [.comic, .comicHeading3]),
        ("{@comicH4 text}", [.comic, .comicHeading4]),
        ("{@comicNote text}", [.comic, .comicNote]),
        ("{@style text|small-caps}", .smallCaps),
        ("{@style text|small-caps;small;capitalize;dnd-font}", [.smallCaps, .small, .capitalize, .dndFont]),
        ("{@style text|large; muted}", [.large, .muted]),
        ("{@u {@sup text}}", [.underline, .superscript]),
    ]

    @Test(arguments: expectedTextStyles)
    func `text style`(markup: String, textStyle: MarkupTextStyle) throws {
        let string = try parse(markup)
        #expect(string.textStyle == textStyle)
    }

    @Test
    func `note is italic`() throws {
        let string = try parse("{@note text}")
        #expect(string.inlinePresentationIntent == .emphasized)
    }

    @Test
    func `nested styles combine`() throws {
        let string = try parse("{@b bold {@i both} bold}")
        #expect(Self.runTexts(string) == ["bold ", "both", " bold"])

        let intents = string.runs.map(\.inlinePresentationIntent)
        #expect(intents == [.stronglyEmphasized, [.stronglyEmphasized, .emphasized], .stronglyEmphasized])
    }

    @Test
    func `nested tag keeps outer attributes`() throws {
        let string = try parse("{@b {@dice 1d6} fire}")
        #expect(Self.runTexts(string) == ["1d6", " fire"])
        #expect(string.inlinePresentationIntent == .stronglyEmphasized)

        let rolls = string.runs.map(\.roll)
        #expect(rolls == [.dice(.dice(.dice(.d6)), name: nil), nil])
    }

    @Test
    func `inner tag overrides outer`() throws {
        let string = try parse("{@hit +3|{@hit 4} to hit}")
        #expect(Self.runTexts(string) == ["+4", " to hit"])

        let rolls = string.runs.map(\.roll)
        #expect(rolls == [.hit(.modifier(4), name: nil), .hit(.modifier(3), name: nil)])
    }

    @Test
    func `font`() throws {
        let string = try parse("{@font ♥|Tarokka Suits}")
        #expect(string.font == "Tarokka Suits")
    }

    @Test(arguments: [
        ("{@color color|e40707}", "e40707"),
        ("{@color ♥|#ff0000}", "ff0000"),
        ("{@color color variable|--rgb-name}", "--rgb-name"),
    ])
    func `color`(markup: String, color: String) throws {
        let string = try parse(markup)
        #expect(string.color == color)
    }

    @Test
    func `highlight color`() throws {
        #expect(try parse("{@highlight text}").highlightColor == nil)
        #expect(try parse("{@highlight text|ff0000}").highlightColor == "ff0000")
    }

    @Test(arguments: ["{@tip tooltip tags|a note}", "{@help tooltip tags|a note}"])
    func `tooltip`(markup: String) throws {
        let string = try parse(markup)
        #expect(string.tooltip == "a note")
    }

    @Test
    func `footnote`() throws {
        let string = try parse("{@footnote text|This is the footnote.|Footnote 1, page 20}")
        #expect(string.footnote == MarkupFootnote(text: "This is the footnote.", title: "Footnote 1, page 20"))
    }

    @Test
    func `footnote without title`() throws {
        let string = try parse("{@footnote text|This is the footnote.}")
        #expect(string.footnote == MarkupFootnote(text: "This is the footnote."))
    }

    @Test(arguments: [
        ("{@homebrew changes|modifications}", MarkupHomebrew(replacing: "modifications")),
        ("{@homebrew additions}", MarkupHomebrew()),
        ("{@homebrew |removals}", MarkupHomebrew(replacing: "removals")),
    ])
    func `homebrew`(markup: String, homebrew: MarkupHomebrew) throws {
        let string = try parse(markup)
        #expect(string.homebrew == homebrew)
    }

    @Test
    func `unit`() throws {
        let string = try parse("{@unit {=amount1/v}|egg|eggs}")
        #expect(string.unit == MarkupUnit(amount: "{=amount1/v}", singular: "egg", plural: "eggs"))
    }

    @Test
    func `variable`() throws {
        let string = try parse("{=amount1/v} eggs")
        #expect(Self.runTexts(string) == ["{=amount1/v}", " eggs"])

        let variables = string.runs.map(\.variable)
        #expect(variables == ["amount1/v", nil])
    }

    static let expectedLabels: [(String, MarkupLabel)] = [
        ("{@atk mw,rw}", .attack("mw,rw")),
        ("{@atkr m}", .attackRoll("m")),
        ("{@actSave dex}", .savingThrow("dex")),
        ("{@actSaveSuccess}", .success),
        ("{@actSaveFail}", .failure(ordinal: nil)),
        ("{@actSaveFail 2}", .failure(ordinal: "2")),
        ("{@actSaveFailBy 5}", .failureBy("5")),
        ("{@actSaveSuccessOrFail}", .failureOrSuccess),
        ("{@actTrigger}", .trigger),
        ("{@actResponse}", .response),
    ]

    @Test(arguments: expectedLabels)
    func `label`(markup: String, label: MarkupLabel) throws {
        let string = try parse(markup)
        #expect(string.label == label)
        #expect(string.inlinePresentationIntent == .emphasized)
    }

    @Test(arguments: [
        ("{@h}", "Hit:", MarkupLabel.hit),
        ("{@m}", "Miss:", MarkupLabel.miss),
        ("{@hom}", "Hit or Miss:", MarkupLabel.hitOrMiss),
    ])
    func `label followed by space`(markup: String, text: String, label: MarkupLabel) throws {
        let string = try parse(markup)
        #expect(Self.runTexts(string) == [text, " "])

        let labels = string.runs.map(\.label)
        #expect(labels == [label, nil])

        let intents = string.runs.map(\.inlinePresentationIntent)
        #expect(intents == [.emphasized, nil])
    }

    @Test(arguments: [
        ("{@dc 13}", MarkupDifficultyClass.value(13)),
        ("{@dc 13|thirteen}", MarkupDifficultyClass.value(13)),
        ("{@dc <$spell_dc__cha$>}", MarkupDifficultyClass.template("<$spell_dc__cha$>")),
        ("{@dcYourSpellSave}", MarkupDifficultyClass.spellSave),
    ])
    func `difficulty class`(markup: String, difficultyClass: MarkupDifficultyClass) throws {
        let string = try parse(markup)
        #expect(string.difficultyClass == difficultyClass)
    }

    static let expectedRolls: [(String, MarkupRoll)] = [
        ("{@dice 1d6}", .dice(.dice(.dice(.d6)), name: nil)),
        ("{@dice 1d20+2|display text|rolled by name}", .dice(.dice(.dice(.d20) + 2), name: "rolled by name")),
        ("{@dice d6;d8}", .dice(.alternatives([.dice(.d6), .dice(.d8)]), name: nil)),
        ("{@dice 1d8 + 3 + summonSpellLevel}",
         .dice(.dice(.dice(.d8) + 3 + .variable(.summonSpellLevel)), name: nil)),
        ("{@dice 2d6 + #$prompt_number:title=Enter a Modifier$#}",
         .dice(.dice(.dice(.d6, count: 2) + .variable(.prompt(Dice.Prompt(title: "Enter a Modifier")))), name: nil)),
        ("{@dice 1d<$die$>}", .dice(.template("1d<$die$>"), name: nil)),
        ("{@autodice 2d10+2}", .autoDice(.dice(.dice(.d10, count: 2) + 2), name: nil)),
        ("{@damage 2d6 + 3}", .damage(.dice(.dice(.d6, count: 2) + 3), name: nil, type: nil)),
        ("{@damage 2d6|||fire}", .damage(.dice(.dice(.d6, count: 2)), name: nil, type: "fire")),
        ("{@d20 -4}", .d20(.modifier(-4), name: nil)),
        ("{@hit 5}", .hit(.modifier(5), name: nil)),
        ("{@hit +5}", .hit(.modifier(5), name: nil)),
        ("{@hit <$to_hit__str$>}", .hit(.special("<$to_hit__str$>"), name: nil)),
        ("{@initiative 2}", .initiative(.modifier(2))),
        ("{@chance 50}", .chance(50, name: nil, success: nil, failure: nil)),
        ("{@chance 25|||Capsizes!|No effect}", .chance(25, name: nil, success: "Capsizes!", failure: "No effect")),
        ("{@coinflip}", .coinFlip(name: nil, success: nil, failure: nil)),
        ("{@coinflip display text|rollee name|success text|failure text}",
         .coinFlip(name: "rollee name", success: "success text", failure: "failure text")),
        ("{@recharge}", .recharge(6)),
        ("{@recharge 5}", .recharge(5)),
        ("{@recharge 4|m}", .recharge(4)),
        ("{@ability str 20}", .abilityCheck(ability: .strength, score: 20, name: nil)),
        ("{@savingThrow str 5}", .savingThrow(ability: .strength, modifier: .modifier(5), name: nil)),
        ("{@skillCheck animal_handling 5}", .skillCheck(skill: .animalHandling, modifier: .modifier(5), name: nil)),
        ("{@scaledice 2d6|1,3,5,7,9|1d6|psi|extra amount}",
         .leveledDice(MarkupLeveledDice(base: .dice(.dice(.d6, count: 2)),
                                        increment: .dice(.d6),
                                        levels: [1, 3, 5, 7, 9],
                                        mode: .psiPoints))),
        ("{@scaledice 2d6;3d6|2-8,9|1d6}",
         .leveledDice(MarkupLeveledDice(base: .alternatives([.dice(.d6, count: 2), .dice(.d6, count: 3)]),
                                        increment: .dice(.d6),
                                        levels: [2, 3, 4, 5, 6, 7, 8, 9],
                                        mode: .spellSlot))),
        ("{@scaledamage 1d10|1-7|1d10}",
         .leveledDamage(MarkupLeveledDice(base: .dice(.dice(.d10)),
                                          increment: .dice(.d10),
                                          levels: [1, 2, 3, 4, 5, 6, 7],
                                          mode: .spellSlot))),
        ("{@scaledamage 50|6-9|10}",
         .leveledDamage(MarkupLeveledDice(base: .dice(50), increment: 10, levels: [6, 7, 8, 9], mode: .spellSlot))),
        ("{@hitYourSpellAttack}", .spellAttack),
    ]

    @Test(arguments: expectedRolls)
    func `roll`(markup: String, roll: MarkupRoll) throws {
        let string = try parse(markup)
        #expect(string.roll == roll)
    }

    @Test(arguments: expectedRolls.map(\.1))
    func `roll round-trips through JSON`(roll: MarkupRoll) throws {
        let data = try JSONEncoder().encode(roll)
        #expect(try JSONDecoder().decode(MarkupRoll.self, from: data) == roll)
    }

    @Test(arguments: [
        ("{@link Discord|https://discord.gg/5etools}", "https://discord.gg/5etools"),
        ("{@link https://5e.tools}", "https://5e.tools"),
        ("{@link the website|5e.tools}", "http://5e.tools"),
        ("{@link mail|mailto:nobody@example.com}", "mailto:nobody@example.com"),
    ])
    func `link`(markup: String, url: String) throws {
        let string = try parse(markup)
        #expect(string.link == URL(string: url))
    }

    static let expectedReferences: [(String, MarkupReference)] = [
        ("{@spell fireball}", .content(.spell, name: "fireball", source: nil)),
        ("{@spell fireball|XPHB|a ball of fire}", .content(.spell, name: "fireball", source: "XPHB")),
        ("{@item armor of resistance||Chain mail of resistance|}",
         .content(.item, name: "armor of resistance", source: nil)),
        ("{@card Vizier|Deck of Many Things|DMG|the vizier}",
         .card(name: "Vizier", set: "Deck of Many Things", source: "DMG")),
        ("{@deity Corellon Larethian|Elven|MTF|Corellon}",
         .deity(name: "Corellon Larethian", pantheon: "Elven", source: "MTF")),
        ("{@class fighter}",
         .characterClass(name: "fighter", source: nil, subclassName: nil, subclassSource: nil, feature: nil)),
        ("{@class fighter|phb|Battle Master|Battle Master|phb|2-0}",
         .characterClass(
             name: "fighter",
             source: "phb",
             subclassName: "Battle Master",
             subclassSource: "phb",
             feature: "2-0",
         )),
        ("{@subclass Knowledge|Cleric|XPHB|FRHoF|Knowledge Domain}",
         .subclass(name: "Knowledge", className: "Cleric", classSource: "XPHB", source: "FRHoF")),
        ("{@subclassFluff Ancestral Guardian|Barbarian||XGE}",
         .subclassFluff(name: "Ancestral Guardian", className: "Barbarian", classSource: nil, source: "XGE")),
        ("{@classFeature Rage|Barbarian||1||optional display text}",
         .classFeature(name: "Rage", className: "Barbarian", classSource: nil, level: 1, source: nil)),
        ("{@subclassFeature Combat Superiority|Fighter|XPHB|Battle Master|XPHB|3|XPHB|Superiority Die}",
         .subclassFeature(
             name: "Combat Superiority",
             className: "Fighter",
             classSource: "XPHB",
             subclassName: "Battle Master",
             subclassSource: "XPHB",
             level: 3,
             source: "XPHB",
         )),
        ("{@quickref Cover||3||total cover}", .quickReference(name: "Cover", source: nil, chapter: 3, header: nil)),
        ("{@book Dungeon Master's Guide|DMG|7|Random Magic Items}",
         .book(id: "DMG", chapter: 7, section: "Random Magic Items", index: nil)),
        ("{@book Dungeon Master's Guide|DMG}", .book(id: "DMG", chapter: nil, section: nil, index: nil)),
        ("{@adventure display text|CoS|3|Treasure|1}",
         .adventure(id: "CoS", chapter: 3, section: "Treasure", index: 1)),
        ("{@area 2|018|x}", .area(id: "018")),
        ("{@filter Warlock Spells|spells|level=1;2|class=Warlock}",
         .filter(page: "spells", filters: ["level=1;2", "class=Warlock"])),
        ("{@5etools feat|feats.html}", .page(path: "feats.html", hash: nil)),
        ("{@5etoolsImg Players Handbook Cover|covers/PHB.webp}", .image(path: "covers/PHB.webp")),
        ("{@5etoolsAudio Saltmarsh Shanty|adventure/GoS/saltmarsh-shanty.opus}",
         .audio(path: "adventure/GoS/saltmarsh-shanty.opus")),
        ("{@loader Tome of Beasts|creature/Kobold Press; Tome of Beasts.json}",
         .loader(path: "creature/Kobold Press; Tome of Beasts.json", mode: nil)),
        ("{@loader UA: When Armies Clash|collection/Unearthed Arcana - When Armies Clash.json|prerelease}",
         .loader(path: "collection/Unearthed Arcana - When Armies Clash.json", mode: "prerelease")),
    ]

    @Test(arguments: expectedReferences)
    func `reference`(markup: String, reference: MarkupReference) throws {
        let string = try parse(markup)
        #expect(string.reference == reference)
    }

    @Test(arguments: expectedReferences.map(\.1) + [
        .adventure(id: "LMoP", chapter: 2, section: "Cragmaw Hideout", index: nil),
        .characterClass(name: "Fighter", source: "XPHB", subclassName: "Champion", subclassSource: nil, feature: nil),
        .filter(page: "spells", filters: ["level=1;2", "class=wizard"]),
        .quickReference(name: "Cover", source: nil, chapter: 3, header: nil),
    ])
    func `reference round-trips through JSON`(reference: MarkupReference) throws {
        let data = try JSONEncoder().encode(reference)
        #expect(try JSONDecoder().decode(MarkupReference.self, from: data) == reference)
    }

    @Test
    func `reference applies only to its text`() throws {
        let string = try parse("Cast {@spell fireball|XPHB} now.")
        #expect(Self.runTexts(string) == ["Cast ", "fireball", " now."])

        let references = string.runs.map(\.reference)
        #expect(references == [nil, .content(.spell, name: "fireball", source: "XPHB"), nil])
    }
}

struct MarkupEntityTests {
    @Test(arguments: [
        (Entity.spell, "spell"),
        (Entity.race, "race"),
        (Entity.monster, "creature"),
        (Entity.legendaryGroup, "legroup"),
    ])
    func `markupTag names the tag for content of the entity`(entity: Entity, tag: String) {
        #expect(entity.markupTag == tag)
    }

    @Test
    func `markupTag is nil for an entity without a tag`() {
        #expect(Entity.book.markupTag == nil)
    }

    @Test
    func `markupTag is the tag that refers to the entity`() {
        for entity in Entity.allCases {
            if let tag = entity.markupTag {
                #expect(Entity(markupTag: tag) == entity)
            }
        }
    }
}

struct MarkupSplitTests {
    @Test
    func `text without tags`() {
        #expect(split("Just some text.") == [.text("Just some text.")])
    }

    @Test
    func `empty string`() {
        #expect(split("") == [])
    }

    @Test
    func `tag between text`() {
        #expect(split("Cast {@spell fireball|XPHB} now.") == [
            .text("Cast "),
            .tag(name: "spell", text: "fireball|XPHB"),
            .text(" now."),
        ])
    }

    @Test
    func `tag without text`() {
        #expect(split("{@h}5 damage") == [.tag(name: "h", text: ""), .text("5 damage")])
    }

    @Test
    func `nested tag`() {
        #expect(split("{@b {@dice 1d6} fire}") == [.tag(name: "b", text: "{@dice 1d6} fire")])
    }

    @Test
    func `variable`() {
        #expect(split("{=amount1/v} eggs") == [.variable("amount1/v"), .text(" eggs")])
    }

    @Test
    func `braces that are not tags`() {
        #expect(split("a {b} c") == [.text("a {b} c")])
    }

    @Test
    func `unclosed tag is text`() {
        #expect(split("a {@b c") == [.text("a {@b c")])
    }

    @Test
    func `arguments separated by pipes`() {
        #expect(arguments("fireball|XPHB|a ball of fire") == ["fireball", "XPHB", "a ball of fire"])
    }

    @Test
    func `empty arguments`() {
        #expect(arguments("Cover||3||total cover") == ["Cover", "", "3", "", "total cover"])
        #expect(arguments("") == [""])
    }

    @Test
    func `pipes within nested tags`() {
        #expect(arguments("+3|{@hit 3|x} to hit") == ["+3", "{@hit 3|x} to hit"])
    }

    @Test
    func `pipes after braces that are not tags`() {
        #expect(arguments("a {b|c") == ["a {b", "c"])
        #expect(arguments("a {b} c|d") == ["a {b} c", "d"])
    }

    @Test
    func `variable in argument`() {
        #expect(arguments("{=amount1/v}|egg|eggs") == ["{=amount1/v}", "egg", "eggs"])
        #expect(arguments("{@b {=amount1/v} egg|eggs}|b") == ["{@b {=amount1/v} egg|eggs}", "b"])
    }

    @Test
    func `escaped pipe`() {
        #expect(arguments(#"a\|b|c"#) == [#"a\|b"#, "c"])
    }

    @Test
    func `argument is trimmed`() {
        let arguments = MarkupParser.Arguments("fireball | XPHB ||3")
        #expect(arguments[0] == "fireball")
        #expect(arguments[1] == "XPHB")
        #expect(arguments[2] == nil)
        #expect(arguments[4] == nil)
    }

    @Test
    func `argument as written`() {
        let arguments = MarkupParser.Arguments("fireball | XPHB ||3")
        #expect(arguments[raw: 0] == "fireball ")
        #expect(arguments[raw: 1] == " XPHB ")
        #expect(arguments[raw: 2] == nil)
        #expect(arguments[raw: 4] == nil)
    }

    @Test
    func `argument with default`() {
        let arguments = MarkupParser.Arguments("fireball | XPHB ||3")
        #expect(arguments[1, default: "PHB"] == "XPHB")
        #expect(arguments[2, default: "PHB"] == "PHB")
        #expect(arguments[4, default: "PHB"] == "PHB")
        #expect(arguments[raw: 1, default: "PHB"] == " XPHB ")
        #expect(arguments[raw: 2, default: "PHB"] == "PHB")
        #expect(arguments[raw: 4, default: "PHB"] == "PHB")
    }

    @Test
    func `argument as integer`() {
        let arguments = MarkupParser.Arguments("fireball | XPHB || 3")
        #expect(arguments[int: 0] == nil)
        #expect(arguments[int: 2] == nil)
        #expect(arguments[int: 3] == 3)
        #expect(arguments[int: 4] == nil)
    }
}

struct MarkupTextTests {
    static let expectedText: [(String, String)] = [
        ("Just some text.", "Just some text."),
        ("", ""),
        ("a {b} c", "a {b} c"),
        ("a {@b c", "a {@b c"),
        ("{#itemEntry Absorbing Tattoo|TCE}", "{#itemEntry Absorbing Tattoo|TCE}"),
        ("{=amount1/v} eggs", "{=amount1/v} eggs"),
        // Text styles.
        ("{@b bold} and {@bold bold}", "bold and bold"),
        ("{@i italic} and {@italic italic}", "italic and italic"),
        ("{@s strike}, {@strike strike}, {@s2 double} and {@strikeDouble double}", "strike, strike, double and double"),
        ("{@u under}, {@underline under}, {@u2 double} and {@underlineDouble double}",
         "under, under, double and double"),
        ("x{@sup 2} and H{@sub 2}O", "x2 and H2O"),
        ("{@kbd Ctrl} and {@code code}", "Ctrl and code"),
        ("{@note Note: {@b this} is a note.}", "Note: this is a note."),
        ("{@style Dungeons & Dragons|small-caps;dnd-font}", "Dungeons & Dragons"),
        ("{@font ♥|Tarokka Suits}", "♥"),
        ("{@color color|e40707}", "color"),
        ("{@highlight highlight}", "highlight"),
        ("{@tip tooltip tags|a note}", "tooltip tags"),
        ("{@help help|some help}", "help"),
        ("{@comic comic} {@comicH1 one} {@comicH2 two} {@comicH3 three} {@comicH4 four} {@comicNote note}",
         "comic one two three four note"),
        ("{@footnote text|This is the footnote.|Footnote 1, page 20}", "text"),
        ("{@homebrew changes|modifications}", "changes"),
        ("{@homebrew additions}", "additions"),
        ("{@homebrew |removals}", "[...]"),
        ("{@unit 1|egg|eggs}", "egg"),
        ("{@unit 2|egg|eggs}", "eggs"),
        ("{@unit 2|egg}", "eggs"),
        ("{@unit {=amount1/v}|egg|eggs}", "egg"),
        // Labels.
        ("{@atk mw}", "Melee Weapon Attack:"),
        ("{@atk rs}", "Ranged Spell Attack:"),
        ("{@atk mw,rw}", "Melee or Ranged Weapon Attack:"),
        ("{@atk ms,rs}", "Melee or Ranged Spell Attack:"),
        ("{@atk m}", "Melee Attack:"),
        ("{@atk aw}", "Area Weapon Attack:"),
        ("{@atk g}", "Magical Attack:"),
        ("{@atk mw,rs,ap}", "Melee Weapon, Ranged Spell, or Area Power Attack:"),
        ("{@atkr m}", "Melee Attack Roll:"),
        ("{@atkr m,r}", "Melee or Ranged Attack Roll:"),
        ("{@actSave dex}", "Dexterity Saving Throw:"),
        ("{@actSave <ability>}", "<ability> Saving Throw:"),
        ("{@actSaveSuccess}", "Success:"),
        ("{@actSaveFail}", "Failure:"),
        ("{@actSaveFail 1}", "First Failure:"),
        ("{@actSaveFail 2}", "Second Failure:"),
        ("{@actSaveFail 4}", "4th Failure:"),
        ("{@actSaveFailBy 5}", "Failure by 5 or More:"),
        ("{@actSaveSuccessOrFail}", "Failure or Success:"),
        ("{@actTrigger}", "Trigger:"),
        ("{@actResponse}", "Response:"),
        ("{@actResponse d}", "Response\u{2014}"),
        ("{@h}5 damage", "Hit: 5 damage"),
        ("{@m}no damage", "Miss: no damage"),
        ("{@hom}5 damage", "Hit or Miss: 5 damage"),
        // Difficulty classes.
        ("{@dc 13}", "DC 13"),
        ("{@dc 13|thirteen}", "DC thirteen"),
        ("{@dcYourSpellSave}", "your spell save DC"),
        // Dice.
        ("{@dice 1d6}", "1d6"),
        ("{@dice 1d20+2|display text|rolled by name}", "display text"),
        ("{@dice d6;d8}", "d6/d8"),
        ("{@dice 2d6 + #$prompt_number:title=Enter a Modifier$#}", "2d6 + (𝑛)"),
        ("{@dice 1d8 + 3 + summonSpellLevel}", "1d8 + 3 + the spell's level"),
        ("{@autodice 2d10+2}", "2d10+2"),
        ("{@damage 2d6 + 3}", "2d6 + 3"),
        ("{@d20 -4}", "-4"),
        ("{@d20 3}", "+3"),
        ("{@hit 5}", "+5"),
        ("{@hit +5}", "+5"),
        ("{@hit -2}", "-2"),
        ("{@hit +3|{@hit 3} to hit}", "+3 to hit"),
        ("{@hit <$to_hit__str$>}", "+<$to_hit__str$>"),
        ("{@initiative 2}", "+2"),
        ("{@chance 50}", "50 percent"),
        ("{@chance 25|25 percent chance}", "25 percent chance"),
        ("{@coinflip}", "flip a coin"),
        ("{@coinflip flipping one}", "flipping one"),
        ("{@recharge}", "(Recharge 6)"),
        ("{@recharge 5}", "(Recharge 5\u{2013}6)"),
        ("{@recharge 4|m}", "Recharge 4\u{2013}6"),
        ("{@ability str 20}", "20\u{A0}(+5)"),
        ("{@ability con 9}", "9\u{A0}(-1)"),
        ("{@ability con 14|+2}", "+2"),
        ("{@savingThrow str 5}", "+5"),
        ("{@skillCheck animal_handling 5}", "+5"),
        ("{@skillCheck athletics -1}", "-1"),
        ("{@scaledice 2d6|1,3,5,7,9|1d6}", "1d6"),
        ("{@scaledice 2d6|1,3,5,7,9|1d6|psi|extra amount}", "extra amount"),
        ("{@scaledamage 1d10|1-7|1d10|psi}", "1d10"),
        ("{@hitYourSpellAttack}", "your spell attack modifier"),
        ("{@hitYourSpellAttack Bonus equals your spell attack modifier}", "Bonus equals your spell attack modifier"),
        // Links.
        ("{@link Discord|https://discord.gg/5etools}", "Discord"),
        ("{@link https://5e.tools}", "https://5e.tools"),
        ("{@filter Warlock Spells|spells|level=1;2|class=Warlock}", "Warlock Spells"),
        ("{@5etools feat|feats.html}", "feat"),
        ("{@5etoolsImg Players Handbook Cover|covers/PHB.webp}", "Players Handbook Cover"),
        ("{@5etoolsAudio Saltmarsh Shanty|adventure/GoS/saltmarsh-shanty.opus}", "Saltmarsh Shanty"),
        ("{@loader Tome of Beasts|creature/Kobold Press; Tome of Beasts.json}", "Tome of Beasts"),
        ("{@book Dungeon Master's Guide|DMG|7|Random Magic Items}", "Dungeon Master's Guide"),
        ("{@adventure display text|CoS|3|Treasure|1}", "display text"),
        ("{@area 2|018|x}", "2"),
        ("{@area 2|018}", "area 2"),
        ("{@area 2|018|u}", "Area 2"),
        // Content.
        ("{@spell fireball}", "fireball"),
        ("{@spell fireball|XPHB}", "fireball"),
        ("{@spell fireball|XPHB|a ball of fire}", "a ball of fire"),
        ("{@skill Animal Handling|XPHB|}", "Animal Handling"),
        ("{@item armor of resistance||Chain mail of resistance|}", "Chain mail of resistance"),
        ("{@creature goblin||goblins}", "goblins"),
        ("{@card Vizier|Deck of Many Things|DMG|the vizier}", "the vizier"),
        ("{@card Vizier|Deck of Many Things}", "Vizier"),
        ("{@deity Corellon Larethian|Elven|MTF|Corellon}", "Corellon"),
        ("{@class fighter|phb|Battle Master|Battle Master|phb|2-0}", "Battle Master"),
        ("{@class fighter}", "fighter"),
        ("{@subclass Knowledge|Cleric|XPHB|FRHoF|Knowledge Domain}", "Knowledge Domain"),
        ("{@subclassFluff Ancestral Guardian|Barbarian||XGE}", "Ancestral Guardian"),
        ("{@classFeature Rage|Barbarian||1||optional display text}", "optional display text"),
        ("{@classFeature Rage|Barbarian|XPHB|1|XPHB}", "Rage"),
        ("{@subclassFeature Combat Superiority|Fighter|XPHB|Battle Master|XPHB|3|XPHB|Superiority Die}",
         "Superiority Die"),
        ("{@quickref Cover||3||total cover}", "total cover"),
        ("{@quickref difficult terrain||3}", "difficult terrain"),
    ]

    @Test(arguments: expectedText)
    func `display text`(markup: String, text: String) throws {
        let string = try parse(markup)
        #expect(String(string.characters) == text)
    }

    static let expectedEntities: [(String, Entity)] = [
        ("action", .action),
        ("background", .background),
        ("backgroundFluff", .backgroundFluff),
        ("boon", .boon),
        ("charoption", .charoption),
        ("cite", .citation),
        ("classFluff", .classFluff),
        ("condition", .condition),
        ("creature", .monster),
        ("creatureFluff", .monsterFluff),
        ("crochet", .crochetPattern),
        ("crochetFluff", Entity(rawValue: "crochetPatternFluff")),
        ("cult", .cult),
        ("deck", .deck),
        ("disease", .disease),
        ("facility", .facility),
        ("feat", .feat),
        ("hazard", .hazard),
        ("item", .item),
        ("itemFluff", .itemFluff),
        ("itemMastery", .itemMastery),
        ("itemProperty", .itemProperty),
        ("language", .language),
        ("legroup", .legendaryGroup),
        ("object", .object),
        ("optfeature", .optionalfeature),
        ("psionic", .psionic),
        ("race", .race),
        ("raceFluff", .raceFluff),
        ("recipe", .recipe),
        ("recipeFluff", .recipeFluff),
        ("reward", .reward),
        ("sense", .sense),
        ("skill", .skill),
        ("spell", .spell),
        ("spellFluff", .spellFluff),
        ("status", .status),
        ("table", .table),
        ("trap", .trap),
        ("variantrule", .variantrule),
        ("vehicle", .vehicle),
        ("vehupgrade", .vehicleUpgrade),
    ]

    @Test(arguments: expectedEntities)
    func `display text of content`(tag: String, entity: Entity) throws {
        let string = try parse("a {@\(tag) Name|SRC} b")
        #expect(String(string.characters) == "a Name b")

        let run = try #require(string.runs.first { $0.reference != nil })
        #expect(run.reference == .content(entity, name: "Name", source: "SRC"))
        #expect(String(string[run.range].characters) == "Name")
    }

    @Test(arguments: ["{@unknown tag}", "{@}", "{@b {@unknown tag}}", "{@Spell fireball}"])
    func `unknown tag throws`(markup: String) {
        #expect(throws: MarkupError.self) {
            try parse(markup)
        }
    }

    @Test
    func `unknown tag is named in the error`() {
        #expect(throws: MarkupError.unknownTag("unknown")) {
            try parse("an {@unknown tag}")
        }
    }

    @Test(arguments: ["{@dice}", "{@dice coin toss}", "{@damage 2d6;}", "{@autodice 1d6 +}"])
    func `invalid dice are given in the error`(markup: String) {
        #expect(throws: MarkupError.self) {
            try parse(markup)
        }
    }

    @Test(arguments: [
        "{@dc}",
        "{@dc high}",
        "{@d20}",
        "{@hit lots}",
        "{@initiative 1d4}",
        "{@chance}",
        "{@chance half}",
        "{@ability str}",
        "{@savingThrow str}",
        "{@skillCheck athletics high}",
    ])
    func `invalid numbers are given in the error`(markup: String) {
        #expect(throws: MarkupError.self) {
            try parse(markup)
        }
    }

    @Test
    func `unknown ability is given in the error`() {
        #expect(throws: MarkupError.unknownAbility("luck")) {
            try parse("{@savingThrow luck 5}")
        }
        #expect(throws: MarkupError.unknownAbility("luck")) {
            try parse("{@ability luck 12}")
        }
    }

    @Test
    func `unknown skill is given in the error`() {
        #expect(throws: MarkupError.unknownSkill("juggling")) {
            try parse("{@skillCheck juggling 5}")
        }
    }

    @Test
    func `invalid numbers are as written in the error`() {
        #expect(throws: MarkupError.invalidNumber("lots")) {
            try parse("{@hit lots} to hit")
        }
    }

    @Test(arguments: [
        ("{@scaledice 2d6}", MarkupError.invalidDice("")),
        ("{@scaledice lots|1-9|1d6}", MarkupError.invalidDice("lots")),
        ("{@scaledice 2d6|1-9|more}", MarkupError.invalidDice("more")),
        ("{@scaledamage 2d6||1d6}", MarkupError.invalidLevels("")),
        ("{@scaledamage 2d6|1-|1d6}", MarkupError.invalidLevels("1-")),
        ("{@scaledamage 2d6|9-1|1d6}", MarkupError.invalidLevels("9-1")),
        ("{@scaledamage 2d6|1-5-9|1d6}", MarkupError.invalidLevels("1-5-9")),
        ("{@scaledamage 2d6|1,high|1d6}", MarkupError.invalidLevels("1,high")),
        ("{@scaledamage 2d6|1-9|1d6|ki}", MarkupError.unknownMode("ki")),
    ])
    func `invalid dice that increase with level`(markup: String, error: MarkupError) {
        #expect(throws: error) {
            try parse(markup)
        }
    }

    @Test
    func `invalid dice are as written in the error`() {
        #expect(throws: MarkupError.invalidDice("coin toss")) {
            try parse("a {@dice coin toss}")
        }
    }
}

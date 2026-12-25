//
//  Entry+Statblock+ReferenceTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct EntryStatblockReferenceTests {
    @Test
    func `Content by tag`() {
        let statblock = Entry.Statblock(name: "Goblin", source: "MM", tag: "creature")
        #expect(statblock.entity == .monster)
        #expect(statblock.reference == .content(.monster, name: "Goblin", source: "MM"))
    }

    @Test
    func `Content by prop`() {
        let statblock = Entry.Statblock(name: "Owlbear", source: "XMM", prop: "crochetPatternFluff")
        #expect(statblock.entity == .crochetPatternFluff)
        #expect(statblock.reference == .content(.crochetPatternFluff, name: "Owlbear", source: "XMM"))
    }

    @Test
    func `Prop is used over tag`() {
        let statblock = Entry.Statblock(name: "Goblin", source: "MM", tag: "creature", prop: "monsterFluff")
        #expect(statblock.entity == .monsterFluff)
        #expect(statblock.reference == .content(.monsterFluff, name: "Goblin", source: "MM"))
    }

    @Test
    func `Content without source`() {
        let statblock = Entry.Statblock(name: "Fireball", tag: "spell")
        #expect(statblock.reference == .content(.spell, name: "Fireball", source: nil))
    }

    @Test
    func `Content by abbreviation`() {
        let statblock = Entry.Statblock(name: "Finesse", source: "PHB", tag: "itemProperty", abbreviation: "F")
        #expect(statblock.reference == .content(.itemProperty, name: "F", source: "PHB"))
    }

    @Test
    func `Card has set`() {
        let statblock = Entry.Statblock(name: "Vizier", source: "DMG", tag: "card", set: "Deck of Many Things")
        #expect(statblock.reference == .card(name: "Vizier", set: "Deck of Many Things", source: "DMG"))
    }

    @Test
    func `Class`() {
        let statblock = Entry.Statblock(name: "Fighter", source: "XPHB", tag: "class")
        #expect(statblock.reference == .characterClass(
            name: "Fighter",
            source: "XPHB",
            subclassName: nil,
            subclassSource: nil,
            feature: nil,
        ))
    }

    @Test
    func `Class feature`() {
        let statblock = Entry.Statblock(name: "Rage", source: "XPHB", tag: "classFeature")
        #expect(statblock.reference == .classFeature(
            name: "Rage",
            className: nil,
            classSource: nil,
            level: nil,
            source: "XPHB",
        ))
    }

    @Test
    func `Deity has pantheon`() {
        let statblock = Entry.Statblock(name: "Bane", source: "SCAG", tag: "deity", pantheon: "Faerûnian")
        #expect(statblock.reference == .deity(name: "Bane", pantheon: "Faerûnian", source: "SCAG"))
    }

    @Test(arguments: [("subclass", nil), (nil, "subclass")] as [(String?, String?)])
    func `Subclass has short name and class`(tag: String?, prop: String?) {
        let statblock = Entry.Statblock(
            name: "Arcana Domain (Cleric)",
            source: "SCAG",
            tag: tag,
            prop: prop,
            shortName: "Arcana",
            className: "Cleric",
            classSource: "PHB",
        )
        #expect(statblock.reference == .subclass(
            name: "Arcana",
            className: "Cleric",
            classSource: "PHB",
            source: "SCAG",
        ))
    }

    @Test
    func `Descriptive text for subclass has short name and class`() {
        let statblock = Entry.Statblock(
            name: "Path of the Ancestral Guardian",
            source: "XGE",
            prop: "subclassFluff",
            shortName: "Ancestral Guardian",
            className: "Barbarian",
            classSource: "PHB",
        )
        #expect(statblock.reference == .subclassFluff(
            name: "Ancestral Guardian",
            className: "Barbarian",
            classSource: "PHB",
            source: "XGE",
        ))
    }

    @Test
    func `Subclass feature`() {
        let statblock = Entry.Statblock(name: "Combat Superiority", source: "XPHB", tag: "subclassFeature")
        #expect(statblock.reference == .subclassFeature(
            name: "Combat Superiority",
            className: nil,
            classSource: nil,
            subclassName: nil,
            subclassSource: nil,
            level: nil,
            source: "XPHB",
        ))
    }

    @Test
    func `Reference is that of tag in markup`() throws {
        let statblock = Entry.Statblock(name: "Goblin", source: "MM", tag: "creature")
        let markup = try AttributedString(markup: "{@creature Goblin|MM}")
        #expect(statblock.reference == markup.runs
            .first?[AttributeScopes.FifthEditionAttributes.ReferenceAttribute.self])
    }

    @Test
    func `No reference without name`() {
        #expect(Entry.Statblock(source: "MM", tag: "creature").reference == nil)
    }

    @Test(arguments: [
        (nil, nil),
        ("userManual", nil),
        (nil, "userManual"),
        ("creature", "userManual"),
    ] as [(String?, String?)])
    func `No reference without known kind of content`(tag: String?, prop: String?) {
        let statblock = Entry.Statblock(name: "Goblin", source: "MM", tag: tag, prop: prop)
        #expect(statblock.entity == nil)
        #expect(statblock.reference == nil)
    }
}

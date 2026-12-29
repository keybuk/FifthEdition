//
//  Creature+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Testing
@testable import FifthEdition

struct CreatureChangeableTests {
    static let goblin = Creature(name: "Goblin",
                                 source: "MM",
                                 damageResistances: [.damage(.cold)],
                                 languages: Creature.Languages(strings: ["Common", "Goblin"]),
                                 trait: [Creature.Trait("Nimble Escape", entries: ["The goblin can hide."])],
                                 action: [Creature.Action("Scimitar", entries: ["The goblin hits."])],
                                 miscTags: [.hasAreasOfEffect])

    @Test
    func `applying(_:) changes each property`() throws {
        let creature = try Self.goblin.applying(Creature.Change(
            damageResistances: [.append([.damage(.fire)])],
            languages: [.append(["Sylvan"])],
            trait: [.removeNamed(["Nimble Escape"])],
            action: [.append([Creature.Action("Shortbow", entries: ["The goblin shoots."])])],
            miscTags: [.removeAll],
        ))
        #expect(creature.damageResistances == [.damage(.cold), .damage(.fire)])
        #expect(creature.languages.strings == ["Common", "Goblin", "Sylvan"])
        #expect(creature.trait == [])
        #expect(creature.action.map(\.name) == ["Scimitar", "Shortbow"])
        #expect(creature.miscTags == [])
    }

    @Test
    func `applying(_:) changes the tags`() throws {
        var goblin = Self.goblin
        goblin.damageDealt = [.slashing]
        goblin.equipment = ["longbow|phb", "shortsword|phb"]
        let creature = try goblin.applying(Creature.Change(
            traitTags: [.append([.feyAncestry])],
            damageDealt: [.append([.acid], ifMissing: true)],
            savingThrowForced: [.append([.dexterity])],
            equipment: [.remove(["longbow|phb"])],
        ))
        #expect(creature.traitTags == [.feyAncestry])
        #expect(creature.damageDealt == [.slashing, .acid])
        #expect(creature.savingThrowForced == [.dexterity])
        #expect(creature.equipment == ["shortsword|phb"])
    }

    @Test
    func `applying(_:) makes each property's changes in order`() throws {
        let creature = try Self.goblin.applying(Creature.Change(
            action: [.removeAll, .append([Creature.Action("Shortbow", entries: ["The goblin shoots."])])],
        ))
        #expect(creature.action.map(\.name) == ["Shortbow"])
    }

    @Test
    func `applying(_:) changes the text of every list of entries last`() throws {
        let creature = try Self.goblin.applying(Creature.Change(
            action: [.append([Creature.Action("Shortbow", entries: ["The goblin shoots."])])],
            entries: [.replace(Replacement("goblin", replacement: "hobgoblin"))],
        ))
        #expect(creature.trait.flatMap(\.entries) == ["The hobgoblin can hide."])
        #expect(creature.action.flatMap(\.entries) == ["The hobgoblin hits.", "The hobgoblin shoots."])
    }

    @Test
    func `applying(_:) fills variables from the creature`() throws {
        let creature = try Self.goblin.applying(Creature.Change(
            trait: [.append([Creature.Trait("<$name$> Rage", entries: ["Angry."])])],
        ))
        #expect(creature.trait.map(\.name) == ["Nimble Escape", "Goblin Rage"])
    }

    @Test
    func `applying(_:) throws when a change can't be made`() {
        #expect(throws: CopyError.missingName("Bite")) {
            try Self.goblin.applying(Creature.Change(action: [.removeNamed(["Bite"])]))
        }
    }

    @Test
    func `applying(_:) removes the note about the size`() throws {
        var creature = Self.goblin
        creature.size.sizes = [.small]
        creature.size.note = "or Medium"
        creature = try creature.applying(Creature.Change(size: [.removeNote]))
        #expect(creature.size.sizes == [.small])
        #expect(creature.size.note == nil)
    }

    @Test
    func `applying(_:) limits the size`() throws {
        var creature = Self.goblin
        creature.size.sizes = [.medium, .gargantuan]
        #expect(try creature.applying(Creature.Change(size: [.limit(to: .large)])).size.sizes == [.medium])
        creature.size.sizes = [.gargantuan]
        #expect(try creature.applying(Creature.Change(size: [.limit(to: .large)])).size.sizes == [.large])
    }

    @Test
    func `applying(_:) changes the hit points`() throws {
        var creature = Self.goblin
        creature.hitPoints = .hp(2 * .d6, given: 7)
        let changed = try creature.applying(Creature.Change(hitPoints: [
            .multiplyAverage(by: 0.5, roundingDown: true),
            .wrapFormula(prefix: "floor((", suffix: ") ÷ 2)"),
        ]))
        #expect(changed.hitPoints == .hp(.function(.floor, (2 * .d6) / 2)))
        #expect(try creature.applying(Creature.Change(hitPoints: [.removeAll])).hitPoints == nil)
    }

    @Test
    func `applying(_:) changes the hit points in either order`() throws {
        var creature = Self.goblin
        creature.hitPoints = .hp(2 * .d6)
        let changed = try creature.applying(Creature.Change(hitPoints: [
            .wrapFormula(prefix: "floor((", suffix: ") ÷ 2)"),
            .multiplyAverage(by: 0.5, roundingDown: true),
        ]))
        #expect(changed.hitPoints == .hp(.function(.floor, (2 * .d6) / 2)))
    }

    @Test
    func `applying(_:) keeps a wrapped formula that isn't dice as text`() throws {
        var creature = Self.goblin
        creature.hitPoints = .hp(2 * .d6)
        let changed = try creature.applying(Creature.Change(hitPoints: [
            .wrapFormula(prefix: "half of ", suffix: ""),
        ]))
        #expect(changed.hitPoints == .other(7, formula: "half of 2d6"))
    }

    @Test
    func `applying(_:) changes fixed hit points, which have no formula to wrap`() throws {
        var creature = Self.goblin
        creature.hitPoints = .fixed(7)
        let changed = try creature.applying(Creature.Change(hitPoints: [
            .multiplyAverage(by: 0.5, roundingDown: true),
            .wrapFormula(prefix: "floor((", suffix: ") ÷ 2)"),
        ]))
        #expect(changed.hitPoints == .fixed(3))
    }

    @Test
    func `applying(_:) adds to bonuses`() throws {
        var creature = Self.goblin
        creature.skills = [.stealth: 6, .perception: 2]
        #expect(try creature.applying(Creature.Change(skills: [.add(-2)])).skills == [.stealth: 4, .perception: 0])
        #expect(try creature.applying(Creature.Change(skills: [.add(1, to: .stealth)])).skills ==
            [.stealth: 7, .perception: 2])
    }

    @Test
    func `applying(_:) adds proficiency, keeping a higher bonus`() throws {
        var creature = Self.goblin
        creature.abilities = [.dexterity: 14, .wisdom: 8]
        creature.challenge = Creature.Challenge(.cr(0.25))
        creature.skills = [.stealth: 6]
        let changed = try creature.applying(Creature.Change(
            savingThrows: [.addProficiency([.dexterity: .proficient])],
            skills: [.addProficiency([.stealth: .proficient, .perception: .expertise])],
        ))
        #expect(changed.savingThrows == [.dexterity: 4])
        #expect(changed.skills == [.stealth: 6, .perception: 3])
    }

    @Test
    func `applying(_:) adds senses, keeping a longer range`() throws {
        var creature = Self.goblin
        creature.senses = [.sense(.darkvision, range: 120)]
        let changed = try creature.applying(Creature.Change(senses: [
            .append([.sense(.darkvision, range: 60), .sense(.blindsight, range: 10)]),
        ]))
        #expect(changed.senses == [.sense(.darkvision, range: 120), .sense(.blindsight, range: 10)])
        #expect(try creature.applying(Creature.Change(senses: [.append([.sense(.darkvision, range: 240)])])).senses ==
            [.sense(.darkvision, range: 240)])
    }

    @Test
    func `applying(_:) multiplies experience points, starting from the challenge rating`() throws {
        var creature = Self.goblin
        creature.challenge = Creature.Challenge(.cr(0.25))
        let changed = try creature.applying(Creature.Change(challenge: [
            .multiplyExperiencePoints(by: 0.5, roundingDown: true),
        ]))
        #expect(changed.challenge?.encounter?.experiencePoints == .xp(25))
        #expect(changed.challenge?.encounter?.challengeRating == .cr(0.25))
    }

    @Test
    func `applying(_:) changes spellcasting, and its text last`() throws {
        var creature = Self.goblin
        creature.spellcasting = [Spellcasting("Innate Spellcasting", headerEntries: ["The goblin casts."])]
        let changed = try creature.applying(Creature.Change(
            spellcasting: [.change(.index(0), .append([.will: [.always: ["{@spell darkness}"]]]))],
            entries: [.replace(Replacement("goblin", replacement: "hobgoblin"))],
        ))
        #expect(changed.spellcasting == [Spellcasting(
            "Innate Spellcasting",
            headerEntries: ["The hobgoblin casts."],
            spells: [.will: [.always: ["{@spell darkness}"]]],
        )])
    }
}

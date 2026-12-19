//
//  Spell+CastingTimeTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/18/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SpellCastingTimeFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    /// Returns a spell with the given casting times.
    ///
    /// - Parameters:
    ///   - castingTime: Times that the spell can take to cast.
    ///   - canBeRitual: Whether the spell can be cast as a ritual.
    /// - Returns: Spell to format.
    static func spell(castingTime: Set<ActivationTime>, canBeRitual: Bool = false) -> Spell {
        Spell(
            name: "Test",
            source: "XPHB",
            level: 1,
            school: .abjuration,
            canBeRitual: canBeRitual,
            castingTime: castingTime,
            range: EffectRange(.point, distance: .feet(30)),
            duration: [EffectDuration(.instant)],
            entries: [],
        )
    }

    @Test
    func `castingTime() formats casting time`() {
        let time = ActivationTime(.action, number: 1)
        let spell = Self.spell(castingTime: [time])
        let formatter = Spell.CastingTimeFormatStyle().locale(Self.locale)
        let formatted = formatter.format(spell)
        #expect(formatted == "Action")

        let attributed = formatter.attributed.format(spell)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.activationTime == time)
    }

    @Test
    func `castingTime() formats casting times in order`() {
        let spell = Self.spell(castingTime: [
            ActivationTime(.minute, number: 1),
            ActivationTime(.action, number: 1),
        ])
        let formatter = Spell.CastingTimeFormatStyle().locale(Self.locale)
        #expect(formatter.format(spell) == "Action or 1 minute")
    }

    @Test
    func `castingTime() formats ritual after casting times`() {
        let spell = Self.spell(castingTime: [ActivationTime(.minute, number: 1)], canBeRitual: true)
        let formatter = Spell.CastingTimeFormatStyle().locale(Self.locale)
        let formatted = formatter.format(spell)
        #expect(formatted == "1 minute or Ritual")

        let attributed = formatter.attributed.format(spell)
        #expect(String(attributed.characters) == formatted)
    }

    @Test
    func `castingTime() omits ritual when spell can't be a ritual`() {
        let spell = Self.spell(castingTime: [ActivationTime(.minute, number: 1)])
        let formatter = Spell.CastingTimeFormatStyle().locale(Self.locale)
        #expect(formatter.format(spell) == "1 minute")
    }

    @Test
    func `castingTime(ritual:) omits ritual`() {
        let spell = Self.spell(castingTime: [ActivationTime(.minute, number: 1)], canBeRitual: true)
        let formatter = Spell.CastingTimeFormatStyle(ritual: .hidden).locale(Self.locale)
        #expect(formatter.format(spell) == "1 minute")
    }

    @Test
    func `castingTime(memberStyle:) formats casting times and ritual in style`() {
        let spell = Self.spell(castingTime: [ActivationTime(.action, number: 1)], canBeRitual: true)
        let formatter = Spell.CastingTimeFormatStyle(
            memberStyle: .activationTime(case: .lowercased, singleNumber: .shown),
        )
        .locale(Self.locale)
        #expect(formatter.format(spell) == "1 action or ritual")
    }

    @Test
    func `castingTime(memberStyle:ritual:) returns format style`() {
        let spell = Self.spell(castingTime: [ActivationTime(.action, number: 1)], canBeRitual: true)
        #expect(spell.formatted(.castingTime().locale(Self.locale)) == "Action or Ritual")
        #expect(
            spell.formatted(
                .castingTime(memberStyle: .activationTime(case: .lowercased, singleNumber: .shown), ritual: .hidden)
                    .locale(Self.locale),
            ) == "1 action",
        )
    }
}

//
//  SpellStats.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/19/26.
//

import FifthEdition
import SwiftUI

/// View displaying a Spell's stats in the format of its edition.
///
/// A ``SpellStats`` view displays a spell's stats with ``ModernSpellStats`` for the modern 5.5e (2024) edition, or
/// with ``LegacySpellStats`` for the legacy 5e (2014) edition.
///
/// The edition is the one inferred from the spell unless another is given, so an app can present every spell in the
/// format of one edition:
/// ```swift
/// SpellStats(spell: spell, edition: .modern)
/// ```
///
/// ## Styling
/// The spell's name and the title of each stat use the active ``tint(_:)`` color. The `statBlock` color can be used
/// to apply the standard coloring to these elements while still using the primary UI color for the values for higher
/// contrast on a display:
/// ```swift
/// SpellStats(spell: spell)
///     .tint(.statBlock)
/// ```
///
/// Inline markup in the casting time, components and duration is displayed in the style set by
/// ``SwiftUICore/View/markupStyle(_:)``.
public struct SpellStats: View {
    /// Spell to display.
    private let spell: Spell

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a spell's stats.
    ///
    /// - Parameters:
    ///   - spell: Spell to display.
    ///   - edition: Edition whose format to display the spell in, or `nil` for the edition inferred from the spell.
    public init(spell: Spell, edition: Edition? = nil) {
        self.spell = spell
        self.edition = edition
    }

    public var body: some View {
        switch edition ?? spell.inferredEdition {
        case .legacy: LegacySpellStats(spell: spell)
        case .modern: ModernSpellStats(spell: spell)
        }
    }
}

#Preview("Inferred (Modern)") {
    let spell = Spell(
        name: "Alarm",
        source: "XPHB",
        level: 1,
        school: .abjuration,
        canBeRitual: true,
        castingTime: [ActivationTime(.minute, number: 1)],
        range: EffectRange(.point, distance: .feet(30)),
        components: [.verbal, .somatic, .material("a bell and silver wire")],
        duration: [EffectDuration(.timed(8...8, .hour))],
        entries: [],
    )

    ScrollView {
        SpellStats(spell: spell)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Inferred (Legacy)") {
    let spell = Spell(
        name: "Alarm",
        source: "PHB",
        reprintedAs: ["Alarm|XPHB"],
        level: 1,
        school: .abjuration,
        canBeRitual: true,
        castingTime: [ActivationTime(.minute, number: 1)],
        range: EffectRange(.point, distance: .feet(30)),
        components: [.verbal, .somatic, .material("a tiny bell and a piece of fine silver wire")],
        duration: [EffectDuration(.timed(8...8, .hour))],
        entries: [],
    )

    ScrollView {
        SpellStats(spell: spell)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Modern (Forced)") {
    let spell = Spell(
        name: "Alarm",
        source: "PHB",
        reprintedAs: ["Alarm|XPHB"],
        level: 1,
        school: .abjuration,
        canBeRitual: true,
        castingTime: [ActivationTime(.minute, number: 1)],
        range: EffectRange(.point, distance: .feet(30)),
        components: [.verbal, .somatic, .material("a tiny bell and a piece of fine silver wire")],
        duration: [EffectDuration(.timed(8...8, .hour))],
        entries: [],
    )

    ScrollView {
        SpellStats(spell: spell, edition: .modern)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy (Forced)") {
    let spell = Spell(
        name: "Alarm",
        source: "XPHB",
        level: 1,
        school: .abjuration,
        canBeRitual: true,
        castingTime: [ActivationTime(.minute, number: 1)],
        range: EffectRange(.point, distance: .feet(30)),
        components: [.verbal, .somatic, .material("a bell and silver wire")],
        duration: [EffectDuration(.timed(8...8, .hour))],
        entries: [],
    )

    ScrollView {
        SpellStats(spell: spell, edition: .legacy)
            .tint(.statBlock)
            .padding()
    }
}

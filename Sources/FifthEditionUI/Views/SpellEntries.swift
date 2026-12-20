//
//  SpellEntries.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import FifthEdition
import SwiftUI

/// View displaying a Spell's description.
///
/// A ``SpellEntries`` view displays the part of a spell beneath its statistics, in the format used in the books:
/// the description of its effect, and then the description of its effect when cast using a higher level spell slot.
///
/// Together with ``SpellStats`` it makes a complete spell:
/// ```swift
/// VStack(alignment: .leading) {
///     SpellStats(spell: spell)
///     SpellEntries(spell: spell)
/// }
/// .tint(.statBlock)
/// ```
///
/// The books of both editions display a spell's description in the same format, so the edition is accepted for
/// consistency with ``SpellStats`` and ignored.
///
/// ## Styling
/// The names of the parts of the description follow the styling of ``EntryView``: headings use the active
/// ``tint(_:)`` color, and inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct SpellEntries: View {
    /// Spell to display.
    private let spell: Spell

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a spell's description.
    ///
    /// - Parameters:
    ///   - spell: Spell to display.
    ///   - edition: Edition whose format to display the spell in, or `nil` for the edition inferred from the spell;
    ///     ignored, since both editions use the same format.
    public init(spell: Spell, edition: Edition? = nil) {
        self.spell = spell
        self.edition = edition
    }

    public var body: some View {
        EntryView(spell.entries + spell.entriesHigherLevel)
            .entryDepth(.inline)
            .padding(.top, 8)
    }
}

#Preview {
    let spell = Spell(
        name: "Burning Hands",
        source: "XPHB",
        level: 1,
        school: .evocation,
        castingTime: [ActivationTime(.action, number: 1)],
        range: EffectRange(.cone, distance: .feet(15)),
        components: [.verbal, .somatic],
        duration: [EffectDuration(.instant)],
        entries: [
            .string(
                "A thin sheet of flames shoots forth from you. Each creature in a 15-foot {@variantrule Cone "
                    + "[Area of Effect]|XPHB|Cone} makes a Dexterity saving throw, taking {@damage 3d6} Fire damage "
                    + "on a failed save or half as much damage on a successful one.",
            ),
            "Flammable objects in the Cone that aren't being worn or carried start {@hazard burning|XPHB}.",
        ],
        entriesHigherLevel: [
            .entries(.init(
                name: "Using a Higher-Level Spell Slot",
                entries: [
                    "The damage increases by {@scaledamage 3d6|1-9|1d6} for each spell slot level above 1.",
                ],
            )),
        ],
    )

    ScrollView {
        VStack(alignment: .leading) {
            SpellStats(spell: spell)
            SpellEntries(spell: spell)
        }
        .tint(.statBlock)
        .padding()
    }
}

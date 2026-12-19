//
//  LegacySpellStats.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import FifthEdition
import SwiftUI

/// View displaying a legacy Spell's stats.
///
/// A ``LegacySpellStats`` view displays the level, school of magic, casting time, range, components and duration of
/// a legacy spell in the format used at the top of spell descriptions in the 2014 5e edition books.
///
/// ## Styling
/// The spell's name and the title of each stat use the active ``tint(_:)`` color. The `statBlock` color can be used
/// to apply the standard coloring to these elements while still using the primary UI color for the values for higher
/// contrast on a display:
/// ```swift
/// LegacySpellStats(spell: spell)
///     .tint(.statBlock)
/// ```
///
/// Inline markup in the casting time, components and duration is displayed in the style set by
/// ``SwiftUICore/View/markupStyle(_:)``.
public struct LegacySpellStats: View {
    @Environment(\.locale) private var locale
    @Environment(\.markupStyle) private var markupStyle

    let spell: Spell

    /// Creates a view of a spell's stats.
    ///
    /// - Parameter spell: Spell to display.
    public init(spell: Spell) {
        self.spell = spell
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("\(spell.name)", bundle: .module)
                .font(.title.lowercaseSmallCaps())
                .fontDesign(.serif)
                .fontWeight(.semibold)
                .foregroundStyle(.tint)

            Text(
                "\(spell, format: .spell(case: .lowercased, number: .ordinal, ritual: .shown), style: markupStyle, locale: locale)",
                bundle: .module,
            )
            .foregroundStyle(Color.primary)
            .italic()

            Stat(
                "Casting Time:",
                "\(spell, format: .castingTime(memberStyle: .activationTime(case: .lowercased, singleNumber: .shown), ritual: .hidden), style: markupStyle, locale: locale)",
            )
            Stat("Range:", "\(spell.range, format: .effectRange(area: .shown), style: markupStyle, locale: locale)")

            if spell.components.isEmpty {
                Stat("Components:", "—")
            } else {
                Stat("Components:", "\(spell.components, style: markupStyle, locale: locale)")
            }

            Stat("Duration:", "\(spell.duration, style: markupStyle, locale: locale)")
        }
    }
}

#Preview {
    let spell = Spell(
        name: "Burning Hands",
        source: "PHB",
        level: 1,
        school: .evocation,
        castingTime: [ActivationTime(.action, number: 1)],
        range: EffectRange(.cone, distance: .feet(15)),
        components: [.verbal, .somatic],
        duration: [EffectDuration(.instant)],
        entries: [],
    )

    ScrollView {
        LegacySpellStats(spell: spell)
            .tint(.statBlock)
            .padding()
    }
}

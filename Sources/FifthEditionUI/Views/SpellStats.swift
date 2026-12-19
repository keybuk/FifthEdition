//
//  SpellStats.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import FifthEdition
import SwiftUI

/// View displaying a Spell's stats.
///
/// A ``SpellStats`` view displays the level, school of magic, casting time, range, components and duration of a
/// spell in the format used at the top of spell descriptions in the books.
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
        VStack(alignment: .leading) {
            Text("\(spell.name)", bundle: .module)
                .font(.title.lowercaseSmallCaps())
                .fontWeight(.bold)
                .foregroundStyle(.tint)

            // TODO: classes that can cast the spell
            Text("\(spell, style: markupStyle, locale: locale)", bundle: .module)
                .foregroundStyle(Color.secondary)
                .italic()

            Stat("Casting Time:", "\(spell, format: .castingTime(), style: markupStyle, locale: locale)")
            Stat("Range:", "\(spell.range, style: markupStyle, locale: locale)")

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

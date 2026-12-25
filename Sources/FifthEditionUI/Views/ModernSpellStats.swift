//
//  ModernSpellStats.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import FifthEdition
import SwiftUI

/// View displaying a modern Spell's stats.
///
/// A ``ModernSpellStats`` view displays the level, school of magic, casting time, range, components and duration of
/// a modern spell in the format used at the top of spell descriptions in the 2024 5.5e edition books.
///
/// ## Styling
/// The spell's name and the title of each stat use the active ``tint(_:)`` color. The `statBlock` color can be used
/// to apply the standard coloring to these elements while still using the primary UI color for the values for higher
/// contrast on a display:
/// ```swift
/// ModernSpellStats(spell: spell)
///     .tint(.statBlock)
/// ```
///
/// Inline markup in the casting time, components and duration is displayed in the style set by
/// ``SwiftUICore/View/markupStyle(_:)``.
public struct ModernSpellStats: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Spell to display.
    private let spell: Spell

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

            // TODO: classes that can cast the spell, after the school, which need looking up from `SpellSources` through a
            // store that is not written yet.
            let levelAndSchool = if spell.level == 0 {
                Text(
                    "\(spell.school, style: markupStyle, locale: locale) \(spell.level, format: .spellLevel(), style: markupStyle, locale: locale)",
                    bundle: .module,
                )
            } else {
                Text(
                    "\(spell.level, format: .spellLevel(), style: markupStyle, locale: locale) \(spell.school, style: markupStyle, locale: locale)",
                    bundle: .module,
                )
            }

            let line = switch (spell.subschools.isEmpty, spell.isTechnomagic) {
            case (true, false):
                levelAndSchool
            case (true, true):
                Text("\(levelAndSchool) (Technomagic)", bundle: .module)
            case (false, false):
                Text("\(levelAndSchool) (\(spell.subschools, style: markupStyle, locale: locale))", bundle: .module)
            case (false, true):
                Text(
                    "\(levelAndSchool) (\(spell.subschools, style: markupStyle, locale: locale); Technomagic)",
                    bundle: .module,
                )
            }

            line
                .foregroundStyle(Color.secondary)
                .italic()

            if spell.canBeRitual {
                Stat("Casting Time:", "\(spell.castingTime, style: markupStyle, locale: locale) or Ritual")
            } else {
                Stat("Casting Time:", "\(spell.castingTime, style: markupStyle, locale: locale)")
            }

            Stat("Range:", "\(spell.range, style: markupStyle, locale: locale)")

            if spell.components.isEmpty {
                Stat("Components:", "—")
            } else {
                Stat("Components:", "\(spell.components, style: markupStyle, locale: locale)")
            }

            Stat("Duration:", "\(spell.duration, style: markupStyle, locale: locale)")
        }
        .idealHeight()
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
        ModernSpellStats(spell: spell)
            .tint(.statBlock)
            .padding()
    }
}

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
        VStack(alignment: .leading, spacing: 4) {
            Text("\(spell.name)", bundle: .module)
                .font(.title.lowercaseSmallCaps())
                .fontDesign(.serif)
                .fontWeight(.semibold)
                .foregroundStyle(.tint)

            let levelAndSchool = if spell.level == 0 {
                Text(
                    "\(spell.school, style: markupStyle, locale: locale) \(spell.level, format: .spellLevel(case: .lowercased), style: markupStyle, locale: locale)",
                    bundle: .module,
                )
            } else {
                Text(
                    "\(spell.level, format: .spellLevel(case: .lowercased, number: .ordinal), style: markupStyle, locale: locale) \(spell.school, format: .spellSchool(case: .lowercased), style: markupStyle, locale: locale)",
                    bundle: .module,
                )
            }

            let subschools = Text(
                "\(spell.subschools, format: .spellSubschools(memberStyle: .spellSubschool(case: .lowercased)), style: markupStyle, locale: locale)",
                bundle: .module,
            )

            let line = switch (spell.subschools.isEmpty, spell.canBeRitual, spell.isTechnomagic) {
            case (true, false, false):
                levelAndSchool
            case (true, true, false):
                Text("\(levelAndSchool) (ritual)", bundle: .module)
            case (true, false, true):
                Text("\(levelAndSchool) (technomagic)", bundle: .module)
            case (true, true, true):
                Text("\(levelAndSchool) (ritual, technomagic)", bundle: .module)
            case (false, false, false):
                Text("\(levelAndSchool) (\(subschools))", bundle: .module)
            case (false, true, false):
                Text("\(levelAndSchool) (\(subschools); ritual)", bundle: .module)
            case (false, false, true):
                Text("\(levelAndSchool) (\(subschools); technomagic)", bundle: .module)
            case (false, true, true):
                Text("\(levelAndSchool) (\(subschools); ritual, technomagic)", bundle: .module)
            }

            line
                .foregroundStyle(Color.primary)
                .italic()

            Stat(
                "Casting Time:",
                "\(spell.castingTime, format: .activationTimes(memberStyle: .activationTime(case: .lowercased, singular: .counted)), style: markupStyle, locale: locale)",
            )
            Stat("Range:", "\(spell.range, format: .effectRange(area: .shown), style: markupStyle, locale: locale)")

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

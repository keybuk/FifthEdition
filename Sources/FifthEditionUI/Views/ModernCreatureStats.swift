//
//  ModernCreatureStats.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/3/26.
//

import FifthEdition
import SwiftUI

/// View displaying a modern Creature's stats.
///
/// A ``ModernCreatureStats`` view displays a modern creature's key statistics in the format used at the top of stat
/// blocks in the 2024 5.5e edition books.
///
/// ## Styling
/// The creature's name, the six abilities, and the title of each stat use the active ``tint(_:)`` color. The
/// `statBlock` color can be used to apply the standard coloring to these elements while still using the primary
/// UI color for the values for higher contrast on a display:
/// ```swift
/// ModernCreatureStats(creature: creature)
///     .tint(.statBlock)
/// ```
///
/// For a more authentic look with the stat values also tinted, apply the tint using ``foregroundStyle(_:)`` at the
/// same time:
/// ```swift
/// ModernCreatureStats(creature: creature)
///     .foregroundStyle(.tint)
///     .tint(.statBlock)
/// ```
public struct ModernCreatureStats: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Creature to display.
    private let creature: Creature

    /// Creates a view of a creature's stats.
    ///
    /// - Parameter creature: Creature to display.
    public init(creature: Creature) {
        self.creature = creature
    }

    public var body: some View {
        VStack(alignment: .leading) {
            Text("\(creature.name)", bundle: .module)
                .font(.title.lowercaseSmallCaps())
                .fontWeight(.bold)
                .foregroundStyle(.tint)

            Divider()
                .background(.tint)
            let sidekick = if let sidekick = creature.sidekick, sidekick.level != nil || !sidekick.isHidden {
                Text("\(sidekick, style: markupStyle, locale: locale); ", bundle: .module)
            } else {
                Text("", bundle: .module)
            }

            let alignment = if creature.alignment == [] {
                Text("", bundle: .module)
            } else if creature.type.isHidden, creature.type.typeNote == nil {
                Text("\(creature.alignment, style: markupStyle, locale: locale)", bundle: .module)
            } else {
                Text(", \(creature.alignment, style: markupStyle, locale: locale)", bundle: .module)
            }

            Text(
                "\(sidekick)\(creature.size, style: markupStyle, locale: locale) \(creature.type, style: markupStyle, locale: locale)\(alignment)",
                bundle: .module,
            )
            .foregroundStyle(Color.secondary)
            .italic()

            HStack(alignment: .firstTextBaseline) {
                if !creature.armorClass.isEmpty {
                    Stat("AC", "\(creature.armorClass, style: markupStyle, locale: locale)")
                        .frame(maxWidth: .infinity, alignment: .leading)
                }

                if let initiativeModifier = creature[.initiative],
                   let passiveInitiative = creature[passive: .initiative]
                {
                    let roll = MarkupRoll.initiative(initiativeModifier)
                    Stat(
                        "Initiative",
                        "\(initiativeModifier, format: .abilityModifier(roll: roll), style: markupStyle, locale: locale) (\(passiveInitiative, style: markupStyle, locale: locale))",
                    )
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
            }

            if let hitPoints = creature.hitPoints {
                Stat(hitPoints.isTemporary ? "Temp HP" : "HP", "\(hitPoints, style: markupStyle, locale: locale)")
            }

            if creature.resources != [:] {
                Stat("Resources", "\(creature.resources, style: markupStyle, locale: locale)")
            }

            if creature.speeds != [:] {
                Stat("Speed", "\(creature.speeds, style: markupStyle, locale: locale)")
            }

            ModernAbilities(creature: creature)

            // Special saving throws and skills are on the line when they are text, and beneath it otherwise.
            if let special = creature.savingThrows.special {
                Stat("Saving Throws", "\(entry: special, style: markupStyle, locale: locale)")
                if !special.isText {
                    EntryView(special)
                }
            }

            if creature.skills != [:] {
                Stat("Skills", "\(creature.skills, style: markupStyle, locale: locale)")
            }
            if let special = creature.skills.special, !special.isText {
                EntryView(special)
            }

            if creature.tools != [:] {
                Stat("Tools", "\(creature.tools, style: markupStyle, locale: locale)")
            }

            if !creature.damageVulnerabilities.isEmpty {
                Stat("Vulnerabilities", "\(creature.damageVulnerabilities, style: markupStyle, locale: locale)")
            }
            if !creature.damageResistances.isEmpty {
                Stat("Resistances", "\(creature.damageResistances, style: markupStyle, locale: locale)")
            }

            let immunities = creature.damageImmunities.union(creature.conditionImmunities)
            if !immunities.isEmpty {
                Stat("Immunities", "\(immunities, style: markupStyle, locale: locale)")
            }

            if !creature.gear.isEmpty {
                Stat("Gear", "\(creature.gear, style: markupStyle, locale: locale)")
            }

            if let passivePerception = creature[passive: .perception] {
                if !creature.senses.isEmpty {
                    Stat(
                        "Senses",
                        "\(creature.senses, style: markupStyle, locale: locale); Passive Perception \(passivePerception, style: markupStyle, locale: locale)",
                    )
                } else {
                    Stat("Senses", "Passive Perception \(passivePerception, style: markupStyle, locale: locale)")
                }
            } else if !creature.senses.isEmpty {
                Stat("Senses", "\(creature.senses, style: markupStyle, locale: locale)")
            }

            if creature.languages != [] {
                Stat("Languages", "\(creature.languages, style: markupStyle, locale: locale)")
            } else {
                Stat("Languages", "None")
            }

            if let challenge = creature.challenge {
                Stat("CR", "\(challenge, style: markupStyle, locale: locale)")
            }
            // TODO: spell level.
            // TODO: class level.
        }
        .idealHeight()
    }
}

#Preview {
    let creature = Creature(
        name: "Adult Red Dragon",
        source: "XMM",
        size: [.huge],
        type: .init(.dragon, tags: ["chromatic"]),
        alignment: [.chaoticEvil],
        armorClass: [19],
        hitPoints: "19d12 + 133",
        speeds: [
            .walk: [40],
            .climb: [40],
            .fly: [80],
        ],
        abilities: [
            .strength: 27,
            .dexterity: 10,
            .constitution: 25,
            .intelligence: 16,
            .wisdom: 13,
            .charisma: 23,
        ],
        savingThrows: [
            .dexterity: 6,
            .wisdom: 7,
        ],
        skills: [
            .perception: 13,
            .stealth: 6,
        ],
        initiative: .proficiency(.expertise),
        damageImmunities: [
            .damage(.fire),
        ],
        senses: [
            .sense(.blindsight, range: 60),
            .sense(.darkvision, range: 120),
        ],
        passivePerception: 23,
        languages: [
            .common,
            .draconic,
        ],
        challenge: .init(17, lair: .xp(20000)),
    )

    ScrollView {
        ModernCreatureStats(creature: creature)
            .tint(.statBlock)
            .padding()
    }
}

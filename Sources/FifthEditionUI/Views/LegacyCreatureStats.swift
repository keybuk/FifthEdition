//
//  LegacyCreatureStats.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/3/26.
//

import FifthEdition
import SwiftUI

/// View displaying a legacy Creature's stats.
///
/// A ``LegacyCreatureStats`` view displays a legacy creature's key statistics in the format used at the top of stat
/// blocks in
/// the 2014 5e edition books.
///
/// ## Styling
/// The creature's name, the six abilities, and the title of each stat use the active ``tint(_:)`` color. The
/// `statBlock` color can be used to apply the standard coloring to these elements while still using the primary
/// UI color for the values for higher contrast on a display:
/// ```swift
/// LegacyCreatureStats(creature: creature)
///     .tint(.statBlock)
/// ```
///
/// For a more authentic look with the stat values also tinted, apply the tint using ``foregroundStyle(_:)`` at the
/// same time:
/// ```swift
/// LegacyCreatureStats(creature: creature)
///     .foregroundStyle(.tint)
///     .tint(.statBlock)
/// ```
public struct LegacyCreatureStats: View {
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
        VStack(alignment: .leading, spacing: 4) {
            Text("\(creature.name)", bundle: .module)
                .font(.title.lowercaseSmallCaps())
                .fontDesign(.serif)
                .fontWeight(.semibold)
                .foregroundStyle(.tint)

            let sidekick = if let sidekick = creature.sidekick, sidekick.level != nil || !sidekick.isHidden {
                Text(
                    "\(sidekick, format: .sidekick(case: .lowercased), style: markupStyle, locale: locale); ",
                    bundle: .module,
                )
            } else {
                Text("", bundle: .module)
            }

            let alignment = if creature.alignment == [] {
                Text("", bundle: .module)
            } else if creature.type.isHidden, creature.type.typeNote == nil {
                Text(
                    "\(creature.alignment, format: .alignments(case: .lowercased), style: markupStyle, locale: locale)",
                    bundle: .module,
                )
            } else {
                Text(
                    ", \(creature.alignment, format: .alignments(case: .lowercased), style: markupStyle, locale: locale)",
                    bundle: .module,
                )
            }

            Text(
                "\(sidekick)\(creature.size, style: markupStyle, locale: locale) \(creature.type, format: .creatureTypes(case: .lowercased), style: markupStyle, locale: locale)\(alignment)",
                bundle: .module,
            )
            .foregroundStyle(Color.primary)
            .italic()

            Divider()
                .background(.tint)

            if !creature.armorClass.isEmpty {
                Stat("Armor Class", "\(creature.armorClass, style: markupStyle, locale: locale)")
            }

            if let hitPoints = creature.hitPoints {
                Stat(
                    hitPoints.isTemporary ? "Temporary Hit Points" : "Hit Points",
                    "\(hitPoints, style: markupStyle, locale: locale)",
                )
            }

            if creature.resources != [:] {
                Stat("Resources", "\(creature.resources, style: markupStyle, locale: locale)")
            }

            if creature.speeds != [:] {
                Stat(
                    "Speed",
                    "\(creature.speeds, format: .speeds(case: .lowercased), style: markupStyle, locale: locale)",
                )
            }

            Divider()
                .background(.tint)

            LegacyAbilities(creature: creature)

            Divider()
                .background(.tint)

            // Special saving throws and skills are on the line when they are text, and beneath it otherwise.
            if creature.savingThrows != [:] {
                Stat("Saving Throws", "\(creature.savingThrows, style: markupStyle, locale: locale)")
            }
            if let special = creature.savingThrows.special, !special.isText {
                EntryView(special)
            }

            if creature.skills != [:] {
                Stat("Skills", "\(creature.skills, style: markupStyle, locale: locale)")
            }
            if let special = creature.skills.special, !special.isText {
                EntryView(special)
            }

            if creature.tools != [:] {
                Stat(
                    "Tools",
                    "\(creature.tools, format: .tools(case: .lowercased), style: markupStyle, locale: locale)",
                )
            }

            if creature.initiative != nil,
               let initiativeModifier = creature[.initiative],
               let passiveInitiative = creature[passive: .initiative]
            {
                let roll = MarkupRoll.initiative(initiativeModifier)
                Stat(
                    "Initiative",
                    "\(initiativeModifier, format: .abilityModifier(roll: roll), style: markupStyle, locale: locale) (\(passiveInitiative, style: markupStyle, locale: locale))",
                )
            }

            if !creature.damageVulnerabilities.isEmpty {
                Stat("Damage Vulnerabilities",
                     "\(creature.damageVulnerabilities, format: .susceptibles(case: .lowercased), style: markupStyle, locale: locale)")
            }
            if !creature.damageResistances.isEmpty {
                Stat("Damage Resistances",
                     "\(creature.damageResistances, format: .susceptibles(case: .lowercased), style: markupStyle, locale: locale)")
            }
            if !creature.damageImmunities.isEmpty {
                Stat("Damage Immunities",
                     "\(creature.damageImmunities, format: .susceptibles(case: .lowercased), style: markupStyle, locale: locale)")
            }
            if !creature.conditionImmunities.isEmpty {
                Stat("Condition Immunities",
                     "\(creature.conditionImmunities, format: .susceptibles(case: .lowercased), style: markupStyle, locale: locale)")
            }

            if let passivePerception = creature[passive: .perception] {
                if !creature.senses.isEmpty {
                    Stat(
                        "Senses",
                        "\(creature.senses, style: markupStyle, locale: locale), passive Perception \(passivePerception, style: markupStyle, locale: locale)",
                    )
                } else {
                    Stat("Senses", "passive Perception \(passivePerception, style: markupStyle, locale: locale)")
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
                HStack(alignment: .firstTextBaseline) {
                    if challenge.encounter != nil {
                        Stat(
                            "Challenge",
                            "\(challenge, format: .challenge(detail: .expanded), style: markupStyle, locale: locale)",
                        )
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }

                    // Added in later books, and useful, so always display.
                    if let proficiencyBonus = creature.proficiencyBonus {
                        Stat("Proficiency Bonus", "\(proficiencyBonus, style: markupStyle, locale: locale)")
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
            }

            // TODO: spell level.
            // TODO: class level.

            Divider()
                .background(.tint)
        }
        .idealHeight()
    }
}

#Preview {
    let creature = Creature(
        name: "Adult Red Dragon",
        source: "MM",
        size: [.huge],
        type: [.dragon],
        alignment: [.chaoticEvil],
        armorClass: [.ac(19, from: ["natural armor"])],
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
            .charisma: 21,
        ],
        savingThrows: [
            .dexterity: 6,
            .constitution: 13,
            .wisdom: 7,
            .charisma: 11,
        ],
        skills: [
            .perception: 13,
            .stealth: 6,
        ],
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
        challenge: 17,
    )

    ScrollView {
        LegacyCreatureStats(creature: creature)
            .tint(.legacyStatBlock)
            .padding()
    }
}

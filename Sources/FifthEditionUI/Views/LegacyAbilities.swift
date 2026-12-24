//
//  LegacyAbilities.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/9/26.
//

import FifthEdition
import SwiftUI

/// View displaying ability scores in the legacy style.
///
/// A ``LegacyAbilities`` view displays the ability scores of a creature or an object in the format used within stat
/// blocks in the 2014 5e edition books. Scores that are special rules are given in full above the others.
///
/// ## Styling
/// The names of the six abilities use the active ``tint(_:)`` color, and so do the modifiers, since they are
/// links. The `statBlock` color can be used to apply the standard coloring to these elements while still using the
/// primary UI color for the scores for higher contrast on a display:
/// ```swift
/// LegacyAbilities(creature: creature)
///     .tint(.statBlock)
/// ```
///
/// For a more authentic look with the scores also tinted, apply the tint using
/// ``foregroundStyle(_:)`` at the
/// same time:
/// ```swift
/// LegacyAbilities(creature: creature)
///     .foregroundStyle(.tint)
///     .tint(.statBlock)
/// ```
///
/// ## Rolls
/// Each modifier has the roll made with it, which the default markup style makes a link. A tap on it performs the
/// action set with ``SwiftUICore/View/onRoll(perform:)``.
public struct LegacyAbilities: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Ability scores to display.
    private let abilities: [Ability: AbilityScore]

    /// Creates a view of a creature's abilities.
    ///
    /// - Parameter creature: Creature to display.
    public init(creature: Creature) {
        abilities = creature.abilities
    }

    /// Creates a view of an object's abilities.
    ///
    /// - Parameter object: Object to display.
    public init(object: Object) {
        abilities = object.abilities
    }

    /// Creates a view of a ship's abilities.
    ///
    /// - Parameter ship: Ship to display.
    public init(ship: Ship) {
        abilities = ship.abilities
    }

    /// Creates a view of a war machine's abilities.
    ///
    /// - Parameter infernalWarMachine: War machine to display.
    public init(infernalWarMachine: InfernalWarMachine) {
        abilities = infernalWarMachine.abilities
    }

    public var body: some View {
        VStack(alignment: .leading) {
            SpecialAbilityScores(abilities: abilities, abilityStyle: .ability(case: .uppercased, width: .short))

            let remaining = Ability.allCases.filter { !(abilities[$0]?.isSpecial ?? false) }
            if !remaining.isEmpty {
                grid(for: remaining)
            }
        }
        // A stack within another can be offered less than its height when there is room for both, and truncates its
        // text.
        .fixedSize(horizontal: false, vertical: true)
    }

    /// Returns a grid of ability scores.
    ///
    /// - Parameter abilities: Abilities to display, from left to right.
    /// - Returns: Grid with a column for each ability, holding its name above its score and modifier.
    private func grid(for abilities: [Ability]) -> some View {
        Grid {
            GridRow {
                ForEach(abilities, id: \.self) { ability in
                    Text(
                        "\(ability, format: .ability(case: .uppercased, width: .short), style: markupStyle, locale: locale)",
                        bundle: .module,
                    )
                    .fontWeight(.bold)
                    .foregroundStyle(.tint)
                    .frame(maxWidth: .infinity)
                }
            }

            GridRow {
                ForEach(abilities, id: \.self) { ability in
                    if let abilityScore = self.abilities[ability],
                       let abilityModifier = AbilityModifier(abilityScore)
                    {
                        let roll = MarkupRoll.abilityCheck(ability: ability, score: abilityScore, name: nil)
                        Text(
                            "\(abilityScore, style: markupStyle, locale: locale) (\(abilityModifier, format: .abilityModifier(roll: roll), style: markupStyle, locale: locale))",
                            bundle: .module,
                        )
                        .frame(maxWidth: .infinity)
                    } else {
                        Text("—", bundle: .module)
                            .frame(maxWidth: .infinity)
                    }
                }
            }
        }
    }
}

#Preview {
    let creature = Creature(
        name: "Adult Red Dragon",
        source: "MM",
        size: [.huge],
        type: [.dragon],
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
    )

    ScrollView {
        LegacyAbilities(creature: creature)
            .tint(.legacyStatBlock)
            .padding()
    }
}

#Preview("Object") {
    let object = Object(
        name: "Captain",
        source: "HB",
        type: .unknown,
        abilities: [.strength: 10, .dexterity: 1, .intelligence: 14, .wisdom: 10, .charisma: 16],
    )

    ScrollView {
        LegacyAbilities(object: object)
            .tint(.legacyStatBlock)
            .padding()
    }
}

#Preview("Special") {
    let creature = Creature(
        name: "Large Beast Form",
        source: "HB",
        size: [.large],
        type: [.beast],
        abilities: [
            .strength: "Your Strength and Dexterity scores are equal to your Wisdom score.",
            .dexterity: "Your Strength and Dexterity scores are equal to your Wisdom score.",
            .constitution: 14,
            .intelligence: 10,
            .wisdom: 18,
            .charisma: 12,
        ],
    )

    ScrollView {
        LegacyAbilities(creature: creature)
            .tint(.legacyStatBlock)
            .padding()
    }
}

//
//  ModernAbilities.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/9/26.
//

import FifthEdition
import SwiftUI

/// View displaying ability scores in the modern style.
///
/// A ``ModernAbilities`` view displays the ability scores of a creature or an object in the format used within stat
/// blocks in the books. Scores that are special rules are given in full beneath the others.
///
/// ## Styling
/// The names of the six abilities use the active ``tint(_:)`` color, and so do the modifiers, since they are
/// links. The `statBlock` color can be used to apply the standard coloring to these elements while still using the
/// primary UI color for the scores for higher contrast on a display:
/// ```swift
/// ModernAbilities(creature: creature)
///     .tint(.statBlock)
/// ```
///
/// For a more authentic look with the scores also tinted, apply the tint using
/// ``foregroundStyle(_:)`` at the
/// same time:
/// ```swift
/// ModernAbilities(creature: creature)
///     .foregroundStyle(.tint)
///     .tint(.statBlock)
/// ```
///
/// ## Rolls
/// Each modifier and saving throw has the roll made with it, which the default markup style makes a link. A tap on it
/// performs the action set with ``SwiftUICore/View/onRoll(perform:)``.
public struct ModernAbilities: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Ability scores to display.
    private let abilities: [Ability: AbilityScore]

    /// Saving throw modifiers to display.
    private let savingThrows: [Ability: AbilityModifier]

    /// Creates a view of a creature's abilities.
    ///
    /// - Parameter creature: Creature to display.
    public init(creature: Creature) {
        abilities = creature.abilities
        savingThrows = Ability.allCases.reduce(into: [:]) { savingThrows, ability in
            savingThrows[ability] = creature[savingThrow: ability]
        }
    }

    /// Creates a view of an object's abilities.
    ///
    /// - Parameter object: Object to display.
    public init(object: Object) {
        abilities = object.abilities
        savingThrows = object.abilities.compactMapValues(AbilityModifier.init)
    }

    /// Creates a view of a ship's abilities.
    ///
    /// - Parameter ship: Ship to display.
    public init(ship: Ship) {
        abilities = ship.abilities
        savingThrows = ship.abilities.compactMapValues(AbilityModifier.init)
    }

    /// Creates a view of a war machine's abilities.
    ///
    /// - Parameter infernalWarMachine: War machine to display.
    public init(infernalWarMachine: InfernalWarMachine) {
        abilities = infernalWarMachine.abilities
        savingThrows = infernalWarMachine.abilities.compactMapValues(AbilityModifier.init)
    }

    public var body: some View {
        VStack(alignment: .leading) {
            if Ability.allCases.contains(where: { !(abilities[$0]?.isSpecial ?? false) }) {
                grids
            }

            SpecialAbilityScores(abilities: abilities, abilityStyle: .ability(width: .short))
        }
        // A stack within another can be offered less than its height when there is room for both, and truncates its
        // text.
        .fixedSize(horizontal: false, vertical: true)
    }

    /// Grids of ability scores, in the arrangement that fits the width.
    private var grids: some View {
        ViewThatFits(in: .horizontal) {
            // Book style: 3x2 with physical scores on top.
            HStack(alignment: .firstTextBaseline) {
                grid(for: .strength, .intelligence)
                grid(for: .dexterity, .wisdom)
                grid(for: .constitution, .charisma)
            }

            // D&D Beyond style: 2x3 with physical scores on left.
            HStack(alignment: .firstTextBaseline) {
                grid(for: .strength, .dexterity, .constitution)
                grid(for: .intelligence, .wisdom, .charisma)
            }
        }
    }

    /// Returns a grid of ability scores.
    ///
    /// - Parameter abilities: Abilities to display, from top to bottom.
    /// - Returns: Grid with the headings, and a row for each ability.
    private func grid(for abilities: Ability...) -> some View {
        Grid(horizontalSpacing: 0, verticalSpacing: 1) {
            header
            ForEach(abilities, id: \.self) { ability in
                scores(for: ability)
            }
        }
        // The cells fill the height of their row, so the grid would otherwise take height from the text around it.
        .fixedSize(horizontal: false, vertical: true)
    }

    /// Row of the grid holding the headings of the modifier and saving throw columns.
    private var header: some View {
        GridRow {
            Color.clear
                .gridCellColumns(2)
                .gridCellUnsizedAxes([.horizontal, .vertical])

            // The columns share the width equally, so a heading can be wider than its column even when the grid fits.
            Text("MOD", bundle: .module)
                .font(.caption)
                .foregroundStyle(Color.secondary)
                .lineLimit(1)
                .minimumScaleFactor(0.5)
            Text("SAVE", bundle: .module)
                .font(.caption)
                .foregroundStyle(Color.secondary)
                .lineLimit(1)
                .minimumScaleFactor(0.5)
        }
    }

    /// Returns a view as a cell of the grid.
    ///
    /// - Parameters:
    ///   - content: View to display in the cell, usually text.
    ///   - ability: Ability of the row, which gives the background its color.
    ///   - isModifier: Whether the cell holds a modifier or saving throw, which has the modifier background.
    /// - Returns: The view with the padding, size and background of a cell.
    private func cell(_ content: some View, for ability: Ability, isModifier: Bool = false) -> some View {
        content
            .padding([.top, .bottom], 4)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(isModifier ? ability.group.modifierBackground : ability.group.scoreBackground)
    }

    /// Returns the row of the grid for an ability.
    /// - Parameter ability: Ability of the row.
    /// - Returns: Row holding the name, score, modifier and saving throw of the ability.
    private func scores(for ability: Ability) -> some View {
        GridRow {
            cell(
                Text(
                    "\(ability, format: .ability(width: .short), style: markupStyle, locale: locale)",
                    bundle: .module,
                )
                .font(.body.lowercaseSmallCaps())
                .fontWeight(.bold)
                .foregroundStyle(.tint)
                .fixedSize(),
                for: ability,
            )

            if let abilityScore = abilities[ability], let abilityModifier = AbilityModifier(abilityScore) {
                cell(Text("\(abilityScore, style: markupStyle, locale: locale)", bundle: .module), for: ability)

                let roll = MarkupRoll.abilityCheck(ability: ability, score: abilityScore, name: nil)
                cell(
                    Text(
                        "\(abilityModifier, format: .abilityModifier(roll: roll), style: markupStyle, locale: locale)",
                        bundle: .module,
                    ),
                    for: ability,
                    isModifier: true,
                )
            } else {
                cell(Text("—", bundle: .module), for: ability)
                cell(Text("—", bundle: .module), for: ability, isModifier: true)
            }

            if let savingThrow = savingThrows[ability] {
                let roll = MarkupRoll.savingThrow(ability: ability, modifier: savingThrow, name: nil)
                cell(
                    Text(
                        "\(savingThrow, format: .abilityModifier(roll: roll), style: markupStyle, locale: locale)",
                        bundle: .module,
                    ),
                    for: ability,
                    isModifier: true,
                )
            } else {
                cell(Text("—", bundle: .module), for: ability, isModifier: true)
            }
        }
    }
}

#Preview {
    let creature = Creature(
        name: "Adult Red Dragon",
        source: "XMM",
        size: [.huge],
        type: [.dragon],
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
    )

    ScrollView {
        ModernAbilities(creature: creature)
            .tint(.statBlock)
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
        ModernAbilities(object: object)
            .tint(.statBlock)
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
        ModernAbilities(creature: creature)
            .tint(.statBlock)
            .padding()
    }
}

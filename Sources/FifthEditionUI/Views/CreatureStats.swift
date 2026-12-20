//
//  CreatureStats.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/19/26.
//

import FifthEdition
import SwiftUI

/// View displaying a Creature's stats in the format of its edition.
///
/// A ``CreatureStats`` view displays a creature's key statistics with ``ModernCreatureStats`` for the modern 5.5e
/// (2024) edition, or with ``LegacyCreatureStats`` for the legacy 5e (2014) edition.
///
/// The edition is the one inferred from the creature unless another is given, so an app can present every creature
/// in the format of one edition:
/// ```swift
/// CreatureStats(creature: creature, edition: .modern)
/// ```
///
/// ## Styling
/// The creature's name, the six abilities, and the title of each stat use the active ``tint(_:)`` color. The
/// `statBlock` color can be used to apply the standard coloring to these elements while still using the primary
/// UI color for the values for higher contrast on a display:
/// ```swift
/// CreatureStats(creature: creature)
///     .tint(.statBlock)
/// ```
///
/// For a more authentic look with the stat values also tinted, apply the tint using ``foregroundStyle(_:)`` at the
/// same time:
/// ```swift
/// CreatureStats(creature: creature)
///     .foregroundStyle(.tint)
///     .tint(.statBlock)
/// ```
public struct CreatureStats: View {
    /// Creature to display.
    private let creature: Creature

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a creature's stats.
    ///
    /// - Parameters:
    ///   - creature: Creature to display.
    ///   - edition: Edition whose format to display the creature in, or `nil` for the edition inferred from the
    ///     creature.
    public init(creature: Creature, edition: Edition? = nil) {
        self.creature = creature
        self.edition = edition
    }

    public var body: some View {
        switch edition ?? creature.inferredEdition {
        case .legacy: LegacyCreatureStats(creature: creature)
        case .modern: ModernCreatureStats(creature: creature)
        }
    }
}

#Preview("Inferred (Modern)") {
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
        CreatureStats(creature: creature)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Inferred (Legacy)") {
    let creature = Creature(
        name: "Adult Red Dragon",
        source: "MM",
        reprintedAs: ["Adult Red Dragon|XMM"],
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
        CreatureStats(creature: creature)
            .tint(.legacyStatBlock)
            .padding()
    }
}

#Preview("Modern (Forced)") {
    let creature = Creature(
        name: "Adult Red Dragon",
        source: "MM",
        reprintedAs: ["Adult Red Dragon|XMM"],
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
        CreatureStats(creature: creature, edition: .modern)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy (Forced)") {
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
        CreatureStats(creature: creature, edition: .legacy)
            .tint(.legacyStatBlock)
            .padding()
    }
}

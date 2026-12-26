//
//  Domain.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import RawRepresentableOptions

/// Domain of a deity.
///
/// The part of the world that a deity watches over, which its clerics may draw their power from. A cleric chooses one
/// of the domains of their deity.
///
/// ## Formatting
/// Use the ``Domain/FormatStyle`` and ``Domain/ListFormatStyle`` structures to format one domain, or the domains of a
/// deity.
@RawRepresentableOptions
public struct Domain: CaseIterable, Codable, Equatable, Hashable, Sendable {
    /// The end of everything, used by homebrew.
    @Option("Apocalypse") public static var apocalypse: Self

    /// Magic, and the secrets behind it.
    @Option("Arcana") public static var arcana: Self

    /// Cats, who have always believed that they are owed one, used by homebrew.
    @Option("Cat") public static var cat: Self

    /// Home, hearth, and good neighbors, used by homebrew.
    @Option("Community") public static var community: Self

    /// Places that light doesn't reach, used by homebrew.
    @Option("Darkness") public static var darkness: Self

    /// The end of life, and those who cause it.
    @Option("Death") public static var death: Self

    /// Metal, and those who work it.
    @Option("Forge") public static var forge: Self

    /// The line between life and death, and keeping things on the right side of it.
    @Option("Grave") public static var grave: Self

    /// Want that is never satisfied, used by homebrew.
    @Option("Hunger") public static var hunger: Self

    /// The chase, used by homebrew.
    @Option("Hunting") public static var hunting: Self

    /// Fair judgment, used by homebrew.
    @Option("Justice") public static var justice: Self

    /// Guarding what must be kept, used by homebrew.
    @Option("Keeper") public static var keeper: Self

    /// Learning, and understanding what was learned.
    @Option("Knowledge") public static var knowledge: Self

    /// Mazes, and those lost in them, used by homebrew.
    @Option("Labyrinth") public static var labyrinth: Self

    /// Health, and the energy that sustains everything living.
    @Option("Life") public static var life: Self

    /// The sun, truth, and burning things with both.
    @Option("Light") public static var light: Self

    /// Desire, used by homebrew.
    @Option("Lust") public static var lust: Self

    /// Compassion, used by homebrew.
    @Option("Mercy") public static var mercy: Self

    /// The moon in all its phases, used by homebrew.
    @Option("Moon") public static var moon: Self

    /// The wild, and everything that lives there.
    @Option("Nature") public static var nature: Self

    /// The hours after sunset, used by homebrew.
    @Option("Night") public static var night: Self

    /// The sea, used by homebrew.
    @Option("Ocean") public static var ocean: Self

    /// Law, and doing as you are told.
    @Option("Order") public static var order: Self

    /// Bonds between people, and an end to fighting.
    @Option("Peace") public static var peace: Self

    /// Doors to elsewhere, used by homebrew.
    @Option("Portal") public static var portal: Self

    /// What is to come, used by homebrew.
    @Option("Prophecy") public static var prophecy: Self

    /// Shadows, and what moves in them, used by homebrew.
    @Option("Shadow") public static var shadow: Self

    /// Storms, sea, and sky.
    @Option("Tempest") public static var tempest: Self

    /// The open road, used by homebrew.
    @Option("Travel") public static var travel: Self

    /// Mischief, lies, and theft.
    @Option("Trickery") public static var trickery: Self

    /// The comfort of dusk, and protection from what follows it.
    @Option("Twilight") public static var twilight: Self

    /// Domain that nobody knows.
    @Option("Unknown") public static var unknown: Self

    /// The nothing between the stars, used by homebrew.
    @Option("Void") public static var void: Self

    /// Battle, and those who are good at it.
    @Option("War") public static var war: Self

    /// The wind, used by homebrew.
    @Option("Wind") public static var wind: Self

    /// Drink, and the morning after, used by homebrew.
    @Option("Wine") public static var wine: Self
}

extension Domain: Comparable {
    /// Domains are ordered by name, as in the books' tables of deities.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}

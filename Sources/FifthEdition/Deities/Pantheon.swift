//
//  Pantheon.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import RawRepresentableOptions

/// Pantheon that a deity belongs to.
///
/// A group of deities worshiped by the same people, or in the same world. Deities of different pantheons may share a
/// name.
@RawRepresentableOptions
public struct Pantheon: CaseIterable, Codable, Equatable, Hashable, Sendable {
    /// Immortal animals, used by homebrew.
    @Option("Amaranthine") public static var amaranthine: Self

    /// Deities of the Celts.
    @Option("Celtic") public static var celtic: Self

    /// Deities who fought the primordials, from the world of the fourth edition.
    @Option("Dawn War") public static var dawnWar: Self

    /// Deities of Krynn.
    @Option("Dragonlance") public static var dragonlance: Self

    /// Deities of the drow.
    @Option("Drow") public static var drow: Self

    /// Deities of the duergar.
    @Option("Duergar") public static var duergar: Self

    /// Deities of the dwarves.
    @Option("Dwarven") public static var dwarven: Self

    /// Deities of Eberron, who may or may not exist.
    @Option("Eberron") public static var eberron: Self

    /// Deities of ancient Egypt.
    @Option("Egyptian") public static var egyptian: Self

    /// Deities of the elves.
    @Option("Elven") public static var elven: Self

    /// Deities of Exandria.
    @Option("Exandria") public static var exandria: Self

    /// Deities of Faerûn, a continent of the Forgotten Realms.
    @Option("Faerûnian") public static var faerunian: Self

    /// Deities of the Forgotten Realms.
    @Option("Forgotten Realms") public static var forgottenRealms: Self

    /// Deities of the gnomes, in some books.
    @Option("Gnome") public static var gnome: Self

    /// Deities of the gnomes, in the other books.
    @Option("Gnomish") public static var gnomish: Self

    /// Deities of ancient Greece.
    @Option("Greek") public static var greek: Self

    /// Deities of Oerth, the world of Greyhawk.
    @Option("Greyhawk") public static var greyhawk: Self

    /// Deities of the halflings.
    @Option("Halfling") public static var halfling: Self

    /// Deities of peoples other than humans.
    @Option("Nonhuman") public static var nonhuman: Self

    /// Deities of the Vikings.
    @Option("Norse") public static var norse: Self

    /// Deities of the orcs.
    @Option("Orc") public static var orc: Self

    /// Dark gods of the Shadow Realm, used by homebrew.
    @Option("Shadow Realm Dark Gods") public static var shadowRealmDarkGods: Self

    /// Lesser gods of the Shadow Realm, used by homebrew.
    @Option("Shadow Realm Godlings") public static var shadowRealmGodlings: Self

    /// Deities of Theros.
    @Option("Theros") public static var theros: Self

    /// Deities of the umbral, used by homebrew.
    @Option("Umbral") public static var umbral: Self

    /// Pantheon that nobody knows.
    @Option("Unknown") public static var unknown: Self

    /// Deities of the yuan-ti.
    @Option("Yuan-ti") public static var yuanTi: Self
}

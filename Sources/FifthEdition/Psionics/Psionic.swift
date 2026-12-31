//
//  Psionic.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import MemberwiseInit
import RawRepresentableOptions

/// Psionic power, which is either a talent or a discipline.
///
/// A discipline gives a character a psychic focus, and a number of modes that they spend psi points to use. A talent
/// is a minor power that costs nothing.
///
/// ## Parsing
/// The collection of psionics in the 5etools data is obtained by parsing ``Psionics`` and iterating the
/// ``Psionics/psionics`` collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Psionic: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the psionic.
    public var name: String

    // MARK: Source

    /// Source identifier this psionic comes from.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this psionic is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this psionic is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this psionic is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this psionic is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Where the psionic is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    /// Psionic that this is a copy of.
    ///
    /// Set when the psionic is decoded as a ``Copy`` of its parent. It is encoded along with every property that was
    /// taken from the parent.
    public var copyOf: UID?

    // MARK: Stats

    /// Type of the psionic.
    public var type: PsionicType

    /// Order of mystics that the psionic belongs to.
    public var order: Order?

    // MARK: Entry

    /// Description of the psionic.
    public var entries: [Entry] = []

    /// Benefit of focusing on the discipline, which may contain inline markup.
    ///
    /// See <doc:Markup>.
    public var focus: String?

    /// Ways to use the discipline.
    public var modes: [Mode] = []
}

extension Psionic: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .psionic
}

extension Psionic: EditionStoring {}

public extension Psionic {
    /// Order of mystics, who each study psionics to their own end.
    @RawRepresentableOptions
    struct Order: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// Mystics who use emotion as a weapon.
        @Option("Avatar") public static var avatar: Self

        /// Mystics who unlock the potential of the mind.
        @Option("Awakened") public static var awakened: Self

        /// Mystics who perfect the body.
        @Option("Immortal") public static var immortal: Self

        /// Mystics who travel in search of knowledge.
        @Option("Nomad") public static var nomad: Self

        /// Mystics who command the elements.
        @Option("Wu Jen") public static var wuJen: Self
    }
}

public extension Psionic {
    /// Type of a psionic.
    ///
    /// Homebrew has types of its own, which are known only by their tag, such as "TK".
    @RawRepresentableOptions
    struct PsionicType: CaseIterable, Equatable, Hashable, Sendable {
        /// Power with a psychic focus, and modes that cost psi points.
        @Option("Discipline") public static var discipline: Self

        /// Minor power, the psionic equal of a cantrip.
        @Option("Talent") public static var talent: Self
    }
}

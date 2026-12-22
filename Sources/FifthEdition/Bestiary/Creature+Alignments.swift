//
//  Creature+Alignments.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/14/26.
//

import MemberwiseInit

public extension Creature {
    /// Alignment.
    ///
    /// A creature’s alignment broadly describes its ethical attitudes and ideals, given in the associated value of
    /// ``alignment(_:chance:note:)``, which may be a single alignment such as ``FifthEdition/Alignment/lawfulGood`` or
    /// a set of possible alignments to choose from.
    ///
    /// Where a creature has multiple such possible choices, `chance` provides the probability of the creature having a
    /// given alignment and `note` provides human-readable text about the choice.
    ///
    /// Special rules are given as human-readable text in the associated value of ``Alignment/special(_:)``.
    enum Alignment: Equatable, Hashable, Sendable {
        /// Alignment, or set of alignments to choose from; `chance` is the percentage chance of the creature having
        /// this alignment, and `note` is human-readable text about the choice.
        case alignment(Set<FifthEdition.Alignment>, chance: Int? = nil, note: String? = nil)

        /// Special rules, given as human-readable text.
        case special(String)
    }
}

extension Creature.Alignment: ExpressibleByStringLiteral {
    /// Initialize ``special(_:)`` from a string literal.
    public init(stringLiteral value: String) {
        self = .special(value)
    }
}

public extension Creature.Alignment {
    /// Lawful good.
    static let lawfulGood: Self = .alignment(.lawfulGood)

    /// Lawful neutral.
    static let lawfulNeutral: Self = .alignment(.lawfulNeutral)

    /// Lawful evil.
    static let lawfulEvil: Self = .alignment(.lawfulEvil)

    /// Neutral good.
    static let neutralGood: Self = .alignment(.neutralGood)

    /// Neutral.
    static let neutral: Self = .alignment(.neutral)

    /// Neutral evil.
    static let neutralEvil: Self = .alignment(.neutralEvil)

    /// Chaotic good.
    static let chaoticGood: Self = .alignment(.chaoticGood)

    /// Chaotic neutral.
    static let chaoticNeutral: Self = .alignment(.chaoticNeutral)

    /// Chaotic evil.
    static let chaoticEvil: Self = .alignment(.chaoticEvil)

    /// Unaligned.
    static let unaligned: Self = .alignment(.unaligned)

    /// Any alignment.
    static let any: Self = .alignment(.any)

    /// Any lawful alignment.
    static let anyLawful: Self = .alignment(.anyLawful)

    /// Any non-lawful alignment.
    static let anyNonLawful: Self = .alignment(.anyNonLawful)

    /// Any alignment neutral on order.
    static let anyNeutralOrder: Self = .alignment(.anyNeutralOrder)

    /// Any chaotic alignment.
    static let anyChaotic: Self = .alignment(.anyChaotic)

    /// Any non-chaotic alignment.
    static let anyNonChaotic: Self = .alignment(.anyNonChaotic)

    /// Any good alignment.
    static let anyGood: Self = .alignment(.anyGood)

    /// Any non-good alignment.
    static let anyNonGood: Self = .alignment(.anyNonGood)

    /// Any alignment neutral on morality.
    static let anyNeutralMorality: Self = .alignment(.anyNeutralMorality)

    /// Any evil alignment.
    static let anyEvil: Self = .alignment(.anyEvil)

    /// Any non-evil alignment.
    static let anyNonEvil: Self = .alignment(.anyNonEvil)

    /// Any neutral alignment.
    static let anyNeutral: Self = .alignment(.anyNeutral)
}

public extension Creature {
    /// Alignments the creature may have.
    ///
    /// A creature’s alignment broadly describes its ethical attitudes and ideals.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Alignments: Equatable, Hashable, Sendable {
        /// One or more alignments the creature may have.
        @Init(label: "_")
        public var alignments: [Alignment]

        /// Human-readable text to prepend to ``alignment``.
        ///
        /// May contain inline markup, see <doc:Markup>.
        public var prefix: String?

        /// Initialize creature's alignment.
        /// - Parameters:
        ///   - alignment: The creature's alignment.
        ///   - prefix: Human-readable text to prepend to ``alignment``.
        public init(_ alignment: Alignment,
                    prefix: String? = nil)
        {
            self.init([alignment], prefix: prefix)
        }
    }
}

extension Creature.Alignments: ExpressibleByArrayLiteral {
    /// Initialize ``alignments`` from an array literal.
    public init(arrayLiteral elements: Creature.Alignment...) {
        self.init(elements)
    }
}

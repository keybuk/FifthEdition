//
//  Entry+AbilityFormula.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import MemberwiseInit
import RawRepresentableOptions

public extension Entry {
    /// Ability-based formula, used by ``Entry/abilityDc(_:)`` and ``Entry/abilityAttackMod(_:)``.
    ///
    /// ## Formatting
    /// Format as a string with ``FormatStyle``, or as an attributed string with ``FormatStyle/Attributed``.
    /// ```swift
    /// Entry.AbilityFormula(name: "Spell", attributes: [.charisma])
    ///     .formatted(.abilityDc())
    /// // "Spell save DC = 8 + Charisma modifier + Proficiency Bonus"
    /// ```
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct AbilityFormula: Equatable, Hashable, Sendable {
        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Abilities the formula may use, in the order to print them.
        public var attributes: [Attribute]
    }
}

extension Entry.AbilityFormula: Entry.Common {}

public extension Entry.AbilityFormula {
    /// Ability that a formula may use.
    ///
    /// Homebrew may describe the ability in its own words, such as "Leadership".
    ///
    /// ## Formatting
    /// Format as a string with ``FormatStyle``, or as an attributed string with ``FormatStyle/Attributed``.
    /// ```swift
    /// Entry.AbilityFormula.Attribute.charisma
    ///     .formatted(.formulaAttribute())
    /// // "Charisma"
    /// ```
    @RawRepresentableOptions
    struct Attribute: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// Strength.
        @Option("str") public static var strength: Self

        /// Dexterity.
        @Option("dex") public static var dexterity: Self

        /// Constitution.
        @Option("con") public static var constitution: Self

        /// Intelligence.
        @Option("int") public static var intelligence: Self

        /// Wisdom.
        @Option("wis") public static var wisdom: Self

        /// Charisma.
        @Option("cha") public static var charisma: Self

        /// Spellcasting ability of whoever uses the formula.
        public static var spellcasting: Self
    }
}

public extension Entry.AbilityFormula.Attribute {
    /// Ability that the attribute is, or `nil` when it is the spellcasting ability or in homebrew's own words.
    var ability: Ability? {
        Ability(abbreviation: rawValue)
    }
}

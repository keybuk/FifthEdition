//
//  Entry+AbilityGeneric.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import MemberwiseInit

public extension Entry {
    /// Generic ability formula.
    ///
    /// ## Formatting
    /// Format as a string with ``FormatStyle``, or as an attributed string with ``FormatStyle/Attributed``.
    /// ```swift
    /// Entry.AbilityGeneric(name: "Miles per hour", entry: "Speed ÷ 10")
    ///     .formatted(.abilityGeneric)
    /// // "Miles per hour = Speed ÷ 10"
    /// ```
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct AbilityGeneric: Equatable, Hashable, Sendable {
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

        /// Formula text, which may contain inline markup, see <doc:Markup>.
        public var entry: String

        /// Abilities the formula may use, in the order to print them.
        public var attributes: [Ability] = []
    }
}

extension Entry.AbilityGeneric: Entry.Common {}

//
//  Entry+Ingredient.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import MemberwiseInit

public extension Entry {
    /// Recipe ingredient.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Ingredient: Equatable, Hashable, Sendable {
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

        /// Ingredient text, whose markup has a variable for each amount.
        public var entry: Entry

        /// Scalable amounts, by number.
        ///
        /// The variables in the markup of ``entry`` refer to the amounts by these numbers.
        public var amounts: [Int: Double] = [:]

        /// Amounts in the original recipe, by number, or empty when the ingredient hasn't been scaled.
        ///
        /// They aren't encoded.
        public var originalAmounts: [Int: Double] = [:]
    }
}

extension Entry.Ingredient: Entry.Common {}

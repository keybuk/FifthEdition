//
//  Entry+Bonus.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import MemberwiseInit

public extension Entry {
    /// Numeric bonus, used by ``Entry/bonus(_:)`` and ``Entry/bonusSpeed(_:)``.
    ///
    /// ## Formatting
    /// Format as a string with ``FormatStyle``, or as an attributed string with ``FormatStyle/Attributed``.
    /// ```swift
    /// Entry.Bonus(value: 2)
    ///     .formatted(.bonus)
    /// // "+2"
    ///
    /// Entry.Bonus(value: 10)
    ///     .formatted(.bonusSpeed)
    /// // "+10 ft."
    /// ```
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Bonus: Equatable, Hashable, Sendable {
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

        /// Bonus value.
        public var value: Int
    }
}

extension Entry.Bonus: Entry.Common {}

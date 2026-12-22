//
//  Entry+Common.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

extension Entry {
    /// Properties common to most types of entry.
    protocol Common {
        /// Name, or heading, of the entry, which may contain inline markup.
        var name: String? { get set }

        /// Source the entry is from.
        var source: String? { get set }

        /// Page within the source.
        var page: Page? { get set }

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        var inSrd: Reference? { get set }

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        var inSrd52: Reference? { get set }

        /// Whether the entry is in the 2014 Basic Rules.
        var inBasicRules: Bool? { get set }

        /// Whether the entry is in the 2024 Basic Rules.
        var inBasicRules2024: Bool? { get set }

        /// Identifier of the entry.
        var id: String? { get set }
    }
}

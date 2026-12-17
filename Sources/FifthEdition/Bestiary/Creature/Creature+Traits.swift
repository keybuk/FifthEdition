//
//  Creature+Traits.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/18/26.
//

import Foundation

extension Creature {
    /// Traits of the creature in the order of a stat block, with the spellcasting displayed as a trait among them.
    ///
    /// Traits with a sort order come first, then those placed before the rest, then the others in the order of their
    /// names, with traits that only apply to one form of the creature last. Traits that are placed alike stay in the
    /// order of ``trait``, with the spellcasting after them.
    ///
    /// A trait is a block of entries with its name, and spellcasting is an ``Entry/spellcasting(_:)`` entry.
    public var sortedTraits: [Entry] {
        // TODO: display inset traits as insets
        let traits = trait.map { trait in
            (name: trait.name, sort: trait.sort, entry: Entry.entries(.init(name: trait.name, entries: trait.entries)))
        }
        let traitSpellcasting = spellcasting.filter { $0.section == .trait }.map { spellcasting in
            (name: spellcasting.name, sort: Int?.none, entry: Entry.spellcasting(spellcasting))
        }

        return (traits + traitSpellcasting).enumerated()
            .sorted { lhs, rhs in
                let lhsKey = Self.traitSortKey(name: lhs.element.name, sort: lhs.element.sort)
                let rhsKey = Self.traitSortKey(name: rhs.element.name, sort: rhs.element.sort)
                return if lhsKey != rhsKey {
                    lhsKey < rhsKey
                } else {
                    lhs.offset < rhs.offset
                }
            }
            .map(\.element.entry)
    }

    /// Names of the traits that are placed before the rest, in their order.
    private static let firstTraits = ["temporary statblock", "special equipment", "shapechanger"]

    /// Returns the key that a trait is ordered by.
    /// - Parameters:
    ///   - name: Name of the trait.
    ///   - sort: Sort order of the trait.
    /// - Returns: Values to compare in turn, which place the trait as the ``sortedTraits`` are ordered.
    private static func traitSortKey(name: String, sort: Int?) -> (group: Int, order: Int, name: String) {
        let name = name.lowercased().trimmingCharacters(in: .whitespaces)

        if let sort {
            return (group: 0, order: sort, name: "")
        }
        if name.hasSuffix(" only)") {
            return (group: 3, order: 0, name: name)
        }
        if let index = firstTraits.firstIndex(of: name) {
            return (group: 1, order: index, name: "")
        }

        return (group: 2, order: 0, name: name)
    }
}

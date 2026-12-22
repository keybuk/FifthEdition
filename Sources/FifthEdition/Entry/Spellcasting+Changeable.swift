//
//  Spellcasting+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

extension Spellcasting: Changeable {
    public typealias Change = SpellcastingChange

    /// Returns the value with a change made.
    ///
    /// Spells at a slot level are found by their level alone, since a change gives no slots; they are kept in
    /// alphabetical order when added or replaced.
    ///
    /// ```swift
    /// try innateSpellcasting.applying(.append([.will: [.always: ["{@spell darkness}"]]]))
    /// ```
    ///
    /// - Parameter change: Change to make.
    /// - Returns: The changed spellcasting entry.
    /// - Throws: ``CopyError/missingItem`` when a spell to replace isn't in the entry, or ``CopyError`` when a text
    ///   change can't be made.
    public func applying(_ change: SpellcastingChange) throws(CopyError) -> Self {
        // Spells are sorted as 5etools sorts them when it makes these changes.
        var value = self
        switch change {
        case let .append(spells):
            for (list, castings) in spells {
                for (casting, addedSpells) in castings {
                    if case .slots = casting, let existing = value.existingCasting(matching: casting, in: list) {
                        value.spells[list]?[existing]?.append(contentsOf: addedSpells)
                        value.spells[list]?[existing]?.sort { $0.entry.lowercased() < $1.entry.lowercased() }
                    } else {
                        value.spells[list, default: [:]][casting, default: []].append(contentsOf: addedSpells)
                    }
                }
            }
        case let .remove(spells):
            for (list, castings) in spells {
                for (casting, removedSpells) in castings {
                    if let existing = value.existingCasting(matching: casting, in: list) {
                        value.spells[list]?[existing]?.removeAll { spell in
                            removedSpells.contains { $0.entry == spell.entry }
                        }
                    }
                }
            }
        case let .replace(replacements):
            for (list, castings) in replacements {
                for (casting, spellReplacements) in castings {
                    guard let existing = value.existingCasting(matching: casting, in: list),
                          var spells = value.spells[list]?[existing] else { throw .missingItem }
                    for spellReplacement in spellReplacements {
                        guard let index = spells.firstIndex(where: { $0.entry == spellReplacement.spell.entry }) else {
                            throw .missingItem
                        }
                        spells.replaceSubrange(index...index, with: spellReplacement.replacements)
                    }
                    value.spells[list]?[existing] = spells.sorted { $0.entry.lowercased() < $1.entry.lowercased() }
                }
            }
        case let .text(textChange):
            if textChange.changes(.name) {
                value.name = try name.applying(textChange.nested)
            }
            if textChange.changes(.headerEntries) {
                value.headerEntries = try headerEntries.applying(each: textChange.nested)
            }
            if textChange.changes(.footerEntries) {
                value.footerEntries = try footerEntries.applying(each: textChange.nested)
            }
        }
        return value
    }
}

extension Spellcasting: TextChangeable {
    /// Returns the value with a change made to its text.
    /// - Parameter change: Change to make.
    /// - Returns: The changed spellcasting entry.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        try applying(.text(change))
    }
}

private extension Spellcasting {
    /// Returns the casting of a list that a change names, matching slots by their level alone.
    /// - Parameters:
    ///   - casting: Casting that the change names.
    ///   - list: List of the casting.
    /// - Returns: The casting of the entry, or `nil` when the list has none that matches.
    func existingCasting(matching casting: Casting, in list: List) -> Casting? {
        guard let castings = spells[list] else { return nil }
        guard case let .slots(level, _) = casting else { return castings[casting] != nil ? casting : nil }
        return castings.keys.first { existing in
            if case let .slots(existingLevel, _) = existing { existingLevel.upperBound == level.upperBound }
            else { false }
        }
    }
}

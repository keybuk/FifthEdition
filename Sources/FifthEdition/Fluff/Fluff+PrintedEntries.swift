//
//  Fluff+PrintedEntries.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/30/26.
//

public extension Fluff {
    /// Returns the lore as it is displayed with the content it is about.
    ///
    /// The lore often starts with an entry that has the name of the content, which is already the heading of the whole,
    /// so the entry is displayed without it. The names need not be the same: "Goblins" is dropped for a goblin. Fluff
    /// that ``preservesName`` keeps it.
    ///
    /// ```swift
    /// let fluff = Fluff<Creature>(name: "Goblin", ..., entries: [.section(.init(name: "Goblins", entries: [...]))])
    /// fluff.printedEntries(for: Creature(name: "Goblin", ...))
    /// // [.section(.init(entries: [...]))]
    /// ```
    ///
    /// - Parameter content: Content to display the lore with, which may be a version of the content that it is about.
    /// - Returns: Entries to display.
    func printedEntries(for content: Content) -> [Entry] {
        guard !preservesName, let first = entries.first else { return entries }

        switch first {
        case var .section(section) where section.isNamed(for: content.name):
            section.name = nil
            return [.section(section)] + entries.dropFirst()
        case var .entries(section) where section.isNamed(for: content.name):
            section.name = nil
            return [.entries(section)] + entries.dropFirst()
        default:
            return entries
        }
    }
}

private extension Entry.Entries {
    /// Returns whether the name of the entry says no more than the name of the content it is about.
    /// - Parameter contentName: Name of the content.
    /// - Returns: `true` when one name is part of the other, without regard to case or plurals.
    func isNamed(for contentName: String) -> Bool {
        guard let name = name?.singularized, !name.isEmpty else { return false }

        let contentName = contentName.singularized
        return !contentName.isEmpty && (name.contains(contentName) || contentName.contains(name))
    }
}

private extension String {
    /// The string in lowercase, with the plural ending of each word removed.
    ///
    /// The result is only for comparing with another, since the ending of some words, such as "elves", is irregular.
    var singularized: String {
        // English names not localized.
        lowercased().split(whereSeparator: \.isWhitespace).map { word in
            if ["ses", "xes", "zes", "ches", "shes"].contains(where: word.hasSuffix) {
                String(word.dropLast(2))
            } else if word.hasSuffix("ies") {
                "\(word.dropLast(3))y"
            } else if word.hasSuffix("s") {
                String(word.dropLast())
            } else {
                String(word)
            }
        }.joined(separator: " ")
    }
}

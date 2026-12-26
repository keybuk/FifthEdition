//
//  Deity+PrintedEntries.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Foundation

public extension Deity {
    /// Returns the description of the deity as it is read, after a picture of its symbol.
    ///
    /// A deity that adds to another has a note that says so before its description.
    ///
    /// ```swift
    /// let deity = Deity(
    ///     name: "Bahgtru",
    ///     source: "VGM",
    ///     extensionOf: "Bahgtru|Orc|SCAG",
    ///     pantheon: .orc,
    ///     entries: ["Bahgtru is strong."],
    /// )
    /// deity.printedEntries()
    /// // "This deity adds to Bahgtru (SCAG), with more information from VGM."
    /// // "Bahgtru is strong."
    /// ```
    ///
    /// - Parameter locale: Locale of the note.
    /// - Returns: Entries to display.
    func printedEntries(locale: Locale = .autoupdatingCurrent) -> [Entry] {
        var printedEntries: [Entry] = []
        if var symbolImage {
            symbolImage.style = symbolImage.style ?? .deitySymbol
            printedEntries.append(.image(symbolImage))
        }
        if let extensionOf {
            let deity = "{@deity \(extensionOf.string)}"
            let note = String(
                localized: "This deity adds to \(deity) (\(extensionOf.source)), with more information from \(source).",
                bundle: .module,
                locale: locale,
            )
            printedEntries.append(.string("{@note \(note)}"))
        }
        return printedEntries + entries
    }
}

//
//  ChapterLocation.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/28/26.
//

/// Where a window is displaying the text of a book or adventure.
struct ChapterLocation: Equatable, Hashable, Sendable {
    /// Index of the chapter.
    let index: Int

    /// Place in the chapter to scroll to, or `nil` for the beginning.
    var place: Place?
}

extension ChapterLocation {
    /// Place in a chapter that a reference can refer to.
    enum Place: Equatable, Hashable, Sendable {
        /// Entry with an identifier.
        case entry(id: String)

        /// Heading, and which of the headings with the same name it is.
        case heading(String, index: Int)
    }
}

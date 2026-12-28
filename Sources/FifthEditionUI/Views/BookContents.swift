//
//  BookContents.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import SwiftUI

/// View displaying the table of contents of a book.
///
/// A ``BookContents`` view displays a line for each chapter, with the headings within it indented beneath,
/// and an image before each that is the name of a stat block. It has everything in the table of contents, whether
/// or not the text of the book has been read.
///
/// Tapping a line performs the action set by ``SwiftUICore/View/onOpenReference(perform:)-(_)->_``. It is passed the
/// same reference to the book that a link in text has, so an app can open both in the same way:
/// ```swift
/// BookContents(book: book)
///     .onOpenReference { reference in
///         if case let .book(id, chapter, section, index) = reference {
///             showBook(id: id, chapter: chapter, section: section, index: index)
///         }
///     }
/// ```
///
/// Place the view within a `ScrollView`, since a table of contents can have hundreds of lines.
///
/// ## Styling
/// Lines are displayed in the primary color. Inline markup is displayed in the style set by
/// ``SwiftUICore/View/markupStyle(_:)``.
public struct BookContents: View {
    /// Book to display the table of contents of.
    private let book: Book

    /// Creates a view of the table of contents of a book.
    ///
    /// - Parameter book: Book to display the table of contents of.
    public init(book: Book) {
        self.book = book
    }

    public var body: some View {
        ContentsList(book)
    }
}

#Preview {
    @Previewable @State var opened: MarkupReference?

    let book = Book(
        name: "Vermin of the Realms",
        id: "VotR",
        source: "VotR",
        group: .homebrew,
        published: .now,
        contents: [
            Contents("Introduction"),
            Contents("The Cellar",
                     ordinal: .chapter(1),
                     headers:
                     "Barrels",
                     .init("Treasure", depth: 1),
                     "Rats",
                     .init("Treasure", depth: 1),
                     .init("Giant Rat", depth: 1, statblock: .named(source: "MM"))),
        ],
    )

    ScrollView {
        BookContents(book: book)
            .padding()
    }
    .tint(.statBlock)
    .frame(width: 400, height: 400)
    .onOpenReference { opened = $0 }
    .popover(item: $opened) { reference in
        Text(verbatim: String(describing: reference))
            .padding()
    }
}

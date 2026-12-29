//
//  BookDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying the details and table of contents of a book.
struct BookDetail: View {
    /// Book to display.
    private let book: Book

    /// Creates a view of a book.
    /// - Parameter book: Book to display.
    init(book: Book) {
        self.book = book
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            BookStats(book: book)
            BookContents(book: book)
        }
        .statBlockStyle(edition: book.edition)
    }
}

#Preview {
    ScrollView {
        BookDetail(book: Book(
            name: "Vermin of the Realms",
            id: "VotR",
            source: "VotR",
            group: .homebrew,
            published: .now,
            author: "A Rat",
            contents: [Contents("Introduction"), Contents("Cheeses", ordinal: .appendix("A"))],
        ))
        .padding()
    }
    .environment(PopoverQueue())
}

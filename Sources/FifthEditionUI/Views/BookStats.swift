//
//  BookStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import SwiftUI

/// View displaying the details of a book.
///
/// A ``BookStats`` view displays the cover of the book above its name, followed by its author and date of
/// publication. The two editions differ only in fonts, so there is one view for both.
///
/// ## Styling
/// The book's name and the label of each detail use the active ``tint(_:)`` color. The `statBlock` color can
/// be used to apply the standard coloring to these elements while still using the primary UI color for the details
/// for higher contrast on a display:
/// ```swift
/// BookStats(book: book)
///     .tint(.statBlock)
/// ```
///
/// The picture of the cover is displayed by the view set by ``SwiftUICore/View/entryImage(content:)``, without which
/// only its credit is.
public struct BookStats: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Book to display.
    private let book: Book

    /// Edition whose format to display the book in.
    private let edition: Edition

    /// Creates a view of the details of a book.
    ///
    /// - Parameters:
    ///   - book: Book to display.
    ///   - edition: Edition whose format to display the book in, or `nil` for the edition inferred from it.
    public init(book: Book, edition: Edition? = nil) {
        self.book = book
        self.edition = edition ?? book.edition
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: edition == .legacy ? 4 : nil) {
            if let cover = book.coverImage {
                EntryImage(cover)
            }

            Text("\(book.name)", bundle: .module)
                .contentHeading(edition: edition)

            if let author = book.author {
                Stat("Author:", "\(author)")
            }

            Stat("Published:", "\(book.published, format: .dateTime.year().month(.wide).day().locale(locale))")
        }
        .idealHeight()
    }
}

#Preview("Inferred (Modern)") {
    let book = Book(
        name: "Vermin of the Realms",
        id: "VotR",
        source: "VotR",
        group: .homebrew,
        published: .now,
        author: "A Rat",
        cover: .path("covers/VotR.webp"),
        coverCredit: "Another Rat",
    )

    ScrollView {
        BookStats(book: book)
            .entryImage { _ in
                LinearGradient(colors: [.indigo, .orange], startPoint: .top, endPoint: .bottom)
                    .aspectRatio(0.77, contentMode: .fit)
            }
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Inferred (Legacy)") {
    let book = Book(
        name: "Vermin of the Realms",
        id: "VotR",
        source: "VotR",
        group: .homebrew,
        published: .distantPast,
        author: "A Rat",
        cover: .path("covers/VotR.webp"),
        coverCredit: "Another Rat",
    )

    ScrollView {
        BookStats(book: book)
            .entryImage { _ in
                LinearGradient(colors: [.indigo, .orange], startPoint: .top, endPoint: .bottom)
                    .aspectRatio(0.77, contentMode: .fit)
            }
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Modern (Forced)") {
    let book = Book(
        name: "Vermin of the Realms",
        id: "VotR",
        source: "VotR",
        group: .homebrew,
        published: .distantPast,
        author: "A Rat",
        cover: .path("covers/VotR.webp"),
        coverCredit: "Another Rat",
    )

    ScrollView {
        BookStats(book: book, edition: .modern)
            .entryImage { _ in
                LinearGradient(colors: [.indigo, .orange], startPoint: .top, endPoint: .bottom)
                    .aspectRatio(0.77, contentMode: .fit)
            }
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy (Forced)") {
    let book = Book(
        name: "Vermin of the Realms",
        id: "VotR",
        source: "VotR",
        group: .homebrew,
        published: .now,
        author: "A Rat",
        cover: .path("covers/VotR.webp"),
        coverCredit: "Another Rat",
    )

    ScrollView {
        BookStats(book: book, edition: .legacy)
            .entryImage { _ in
                LinearGradient(colors: [.indigo, .orange], startPoint: .top, endPoint: .bottom)
                    .aspectRatio(0.77, contentMode: .fit)
            }
            .tint(.statBlock)
            .padding()
    }
}

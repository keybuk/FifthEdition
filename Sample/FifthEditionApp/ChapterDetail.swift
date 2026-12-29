//
//  ChapterDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying the text of a chapter of a book or adventure, with buttons to turn to other chapters.
struct ChapterDetail<Corpus: PublishedCorpus>: View {
    /// Library that the text is read from.
    @Environment(Library.self) private var library

    /// What the window is displaying.
    @Environment(Navigation.self) private var navigation

    /// Error reading the text, or `nil` when there isn't one.
    @State private var error: LoadError?

    /// Whether the text has been read, or can't be.
    @State private var isFinished = false

    /// Book or adventure with its text, or `nil` when it hasn't been read.
    @State private var text: Corpus?

    /// Location in the text to display.
    private let chapter: ChapterLocation

    /// Book or adventure, without its text.
    private let corpus: Corpus

    /// Kind of content that the book or adventure is listed as.
    private let kind: ContentKind

    /// Creates a view of the text of a chapter.
    /// - Parameters:
    ///   - corpus: Book or adventure to display a chapter of.
    ///   - kind: Kind of content that it is listed as.
    ///   - chapter: Location in the text to display.
    init(_ corpus: Corpus, kind: ContentKind, chapter: ChapterLocation) {
        self.chapter = chapter
        self.corpus = corpus
        self.kind = kind
    }

    var body: some View {
        VStack(spacing: 0) {
            content
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            Divider()
            chapterButtons
        }
        .task {
            do {
                text = try await library.text(of: corpus)
            } catch {
                self.error = error as? LoadError
            }
            isFinished = true
        }
    }

    /// Text of the chapter, or what to show without it.
    @ViewBuilder
    private var content: some View {
        if let text, text.entries.indices.contains(chapter.index) {
            chapterText(of: text)
                // Start at the top of another chapter.
                .id(chapter.index)
        } else if isFinished {
            ContentUnavailableView {
                Label("No Text", systemImage: "book")
            } description: {
                if let error {
                    Text(verbatim: error.localizedDescription)
                }
            }
        } else {
            ProgressView()
        }
    }

    /// Returns the view of the chapter, scrolled to the place in it that was opened.
    /// - Parameter text: Book or adventure with its text.
    /// - Returns: Scroll view.
    private func chapterText(of text: Corpus) -> some View {
        ScrollViewReader { proxy in
            ScrollView {
                entries(of: text)
                    .statBlockStyle(edition: corpus.edition)
                    .referencePopover(in: text)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
            }
            .textSelection(.enabled)
            .onChange(of: navigation.openCount, initial: true) {
                // This view can be updated for the count before it is given the new location.
                guard let chapter = navigation.selection.location?.chapter, chapter.index == self.chapter.index,
                      let indexPath = indexPath(of: chapter.place, in: text.entries[chapter.index])
                else { return }

                // A scroll view that isn't shown yet stops short, so scroll once it has been.
                Task { proxy.scrollTo(indexPath, anchor: .top) }
            }
        }
    }

    /// Returns the view of the entries of the chapter.
    /// - Parameter text: Book or adventure with its text.
    /// - Returns: View for its type.
    @ViewBuilder
    private func entries(of text: Corpus) -> some View {
        if let adventure = text as? Adventure {
            AdventureEntries(adventure: adventure, chapter: chapter.index)
        } else if let book = text as? Book {
            BookEntries(book: book, chapter: chapter.index)
        }
    }

    /// Returns the index path of a place in the chapter.
    /// - Parameters:
    ///   - place: Place to find, or `nil` for the beginning.
    ///   - entry: Entry of the chapter.
    /// - Returns: `nil` if the chapter doesn't have the place.
    private func indexPath(of place: ChapterLocation.Place?, in entry: Entry) -> IndexPath? {
        switch place {
        case let .entry(id): entry.indexPath(ofEntryWithID: id)
        case let .heading(heading, index): entry.indexPath(ofSection: heading, index: index)
        case nil: []
        }
    }

    /// Buttons that open the chapters on either side, and the table of contents.
    private var chapterButtons: some View {
        // The titles don't fit on iPhone with the largest text.
        ViewThatFits(in: .horizontal) {
            chapterButtonRow
            chapterButtonRow
                .labelStyle(.iconOnly)
        }
        .buttonStyle(.borderless)
        .padding()
    }

    /// Row of the buttons.
    private var chapterButtonRow: some View {
        HStack {
            chapterButton("Previous", systemImage: "chevron.left", index: chapter.index - 1)
            Spacer()
            Button("Contents", systemImage: "list.bullet") {
                open(nil)
            }
            Spacer()
            chapterButton("Next", systemImage: "chevron.right", index: chapter.index + 1)
        }
    }

    /// Returns a button that opens a chapter, which is disabled when there isn't one.
    /// - Parameters:
    ///   - title: Title of the button.
    ///   - systemImage: Name of the symbol of the button.
    ///   - index: Index of the chapter.
    /// - Returns: Button.
    private func chapterButton(_ title: LocalizedStringKey, systemImage: String, index: Int) -> some View {
        Button(title, systemImage: systemImage) {
            open(ChapterLocation(index: index))
        }
        .disabled(!corpus.contents.indices.contains(index))
    }

    /// Opens a location in this book or adventure.
    /// - Parameter chapter: Location in its text, or `nil` for its table of contents.
    private func open(_ chapter: ChapterLocation?) {
        navigation.open(WindowLocation(kind: kind, identity: corpus.identity, chapter: chapter))
    }
}

#Preview("No Text") {
    ChapterDetail(Book(
        name: "Vermin of the Realms",
        id: "VotR",
        source: "VotR",
        group: .homebrew,
        published: .now,
        contents: [Contents("Introduction"), Contents("Cheeses", ordinal: .appendix("A"))],
    ), kind: .books, chapter: ChapterLocation(index: 0))
        .environment(Library())
        .environment(Navigation())
        .environment(PopoverQueue())
}

//
//  CorpusDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import SwiftUI

/// View displaying the book or adventure selected in a list, or the text of a chapter of it.
struct CorpusDetail<Corpus: PublishedCorpus, Detail: View>: View {
    /// Makes the view of the details of the book or adventure selected.
    private let detail: (Corpus) -> Detail

    /// Books or adventures listed.
    private let groups: [SourceGroup<Corpus>]

    /// Location displayed.
    private let location: WindowLocation?

    /// Creates a view of the book or adventure selected in a list.
    /// - Parameters:
    ///   - groups: Books or adventures listed.
    ///   - location: Location to display.
    ///   - detail: Makes the view of the details of the book or adventure selected.
    init(
        groups: [SourceGroup<Corpus>],
        location: WindowLocation?,
        @ViewBuilder detail: @escaping (Corpus) -> Detail,
    ) {
        self.detail = detail
        self.groups = groups
        self.location = location
    }

    var body: some View {
        if let location, let chapter = location.chapter, let corpus = selectedCorpus {
            ChapterDetail(corpus, kind: location.kind, chapter: chapter)
                // Read the text again only when the book or adventure changes.
                .id(corpus.id)
        } else {
            ContentDetail(groups: groups, selection: location?.identity, detail: detail)
        }
    }

    /// Book or adventure selected, or `nil` when none is.
    private var selectedCorpus: Corpus? {
        guard let location else { return nil }
        return groups.lazy.flatMap(\.contents).first { $0.identity == location.identity }
    }
}

#Preview {
    let book = Book(name: "Vermin of the Realms", id: "VotR", source: "VotR", group: .homebrew, published: .now)

    CorpusDetail(groups: [
        SourceGroup(contents: [book], source: Source(id: book.source, name: book.name, published: book.published)),
    ], location: WindowLocation(kind: .books, identity: book.identity)) { book in
        BookDetail(book: book)
    }
    .environment(Library())
    .environment(Navigation())
    .environment(PopoverQueue())
}

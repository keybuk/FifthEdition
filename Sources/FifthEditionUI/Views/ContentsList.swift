//
//  ContentsList.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import SwiftUI

/// View displaying a table of contents.
///
/// Each entry is a line in bold, with the headings within it indented beneath. A line is a link to the reference for
/// the entry or heading, which performs the action set by ``SwiftUICore/View/onOpenReference(perform:)-(_)->_``.
///
/// The longest table of contents has hundreds of lines, so they are in a lazy stack.
struct ContentsList: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Book or adventure to display the table of contents of.
    private let corpus: any PublishedCorpus

    /// Creates a view displaying a table of contents.
    /// - Parameter corpus: Book or adventure to display the table of contents of.
    init(_ corpus: any PublishedCorpus) {
        self.corpus = corpus
    }

    var body: some View {
        LazyVStack(alignment: .leading, spacing: 8) {
            ForEach(corpus.contents.indices, id: \.self) { chapter in
                line(for: corpus.reference(toChapter: chapter)) {
                    Text("\(corpus.contents[chapter], style: markupStyle, locale: locale)", bundle: .module)
                        .bold()
                }

                let headers = corpus.contents[chapter].headers
                ForEach(headers.indices, id: \.self) { index in
                    line(for: corpus.reference(toChapter: chapter, header: index)) {
                        heading(headers[index])
                    }
                    .padding(.leading, CGFloat(1 + (headers[index].depth ?? 0)) * 16)
                }
            }
        }
    }

    /// Returns the view of a heading, with an image before that of a stat block.
    /// - Parameter header: Heading to display.
    private func heading(_ header: Header) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 4) {
            if header.statblock != nil {
                Image(systemName: "text.rectangle")
                    .foregroundStyle(.secondary)
                    .accessibilityLabel(Text("Stat Block", bundle: .module))
            }

            Text(markup: header.header, style: markupStyle, locale: locale)
        }
    }

    /// Returns a line of the table of contents, which can be tapped anywhere along it.
    /// - Parameters:
    ///   - reference: Reference to open when the line is tapped.
    ///   - content: Text of the line.
    @ViewBuilder
    private func line(for reference: MarkupReference?, @ViewBuilder content: () -> some View) -> some View {
        if let url = reference?.url {
            Link(destination: url) {
                content()
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .contentShape(.rect)
            }
            .buttonStyle(.plain)
        }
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
                     .init("Behind the Barrels", depth: 1),
                     .init("Treasure", depth: 1),
                     "Rats",
                     .init("Treasure", depth: 1),
                     .init("Giant Rat", depth: 1, statblock: .named(source: "MM"))),
            Contents("Cheeses", ordinal: .appendix("A")),
        ],
    )

    ScrollView {
        ContentsList(book)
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

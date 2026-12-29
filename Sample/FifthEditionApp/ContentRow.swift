//
//  ContentRow.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition
import SwiftUI

/// View of content in a list, displaying its name and page, or the date of publication of a book or adventure.
struct ContentRow: View {
    /// Content to display.
    private let content: any DecodableContent

    /// Creates a view of content in a list.
    /// - Parameter content: Content to display.
    init(_ content: any DecodableContent) {
        self.content = content
    }

    var body: some View {
        VStack(alignment: .leading) {
            Text(verbatim: content.name)
            Group {
                if let page = (content as? any PublishedContent)?.page {
                    Text("Page \(page.description)")
                } else if let corpus = content as? any PublishedCorpus {
                    Text(corpus.published, format: Date.FormatStyle(date: .abbreviated))
                }
            }
            .font(.caption)
            .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    List {
        ContentRow(Creature(name: "Aboleth", source: "XMM", page: 12))
        ContentRow(Creature(name: "Aboleth", source: "XMM"))
        ContentRow(Book(name: "Monster Manual", id: "XMM", source: "XMM", group: .core, published: .now))
    }
}

//
//  SearchResultRow.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/23/26.
//

import FifthEdition
import SwiftUI

/// View of content of any kind in a list, displaying its name and page beside its token or the symbol of its kind.
struct SearchResultRow: View {
    /// Search result to display.
    private let result: SearchResult

    /// Creates a view of a search result in a list.
    /// - Parameter result: Search result to display.
    init(_ result: SearchResult) {
        self.result = result
    }

    var body: some View {
        // A list has to make every row to count them, not only those shown, when the outermost view is conditional.
        HStack {
            if let creature = result.content as? Creature {
                CreatureRow(creature)
            } else {
                ContentKindLabel(result.kind)
                    .labelStyle(.iconOnly)
                    .foregroundStyle(.secondary)
                    // The size of a token, so that the names line up.
                    .frame(width: 32, height: 32)
                ContentRow(result.content)
            }
        }
    }
}

#Preview {
    List {
        SearchResultRow(SearchResult(
            content: Creature(name: "Blink Dog", source: "XMM", page: 44, hasToken: true),
            kind: .creatures,
        ))
        SearchResultRow(SearchResult(
            content: Rule(name: "Blindsight", source: "XPHB", page: 361, entries: []),
            kind: .rules,
        ))
    }
}

//
//  ContentRow.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition
import SwiftUI

/// View of content in a list, displaying its name and page.
struct ContentRow<Content: PublishedContent>: View {
    /// Content to display.
    private let content: Content

    /// Creates a view of content in a list.
    /// - Parameter content: Content to display.
    init(_ content: Content) {
        self.content = content
    }

    var body: some View {
        VStack(alignment: .leading) {
            Text(verbatim: content.name)
            if let page = content.page {
                Text("Page \(page.description)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

#Preview {
    List {
        ContentRow(Creature(name: "Aboleth", source: "XMM", page: 12))
        ContentRow(Creature(name: "Aboleth", source: "XMM"))
    }
}

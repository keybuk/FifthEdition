//
//  SearchResult.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/23/26.
//

import FifthEdition

/// Content of any kind that matches a search.
struct SearchResult: Sendable {
    /// Content that matches.
    let content: any DecodableContent

    /// Kind of the content.
    let kind: ContentKind

    /// Page that the content is printed on, or `nil` when it has none.
    let page: Page?

    /// Creates a search result.
    /// - Parameters:
    ///   - content: Content that matches.
    ///   - kind: Kind of the content.
    init(content: any DecodableContent, kind: ContentKind) {
        self.content = content
        self.kind = kind
        // Sorting thousands of results by page takes much longer when each comparison has to look for it.
        page = (content as? any PublishedContent)?.page
    }
}

extension SearchResult: Identifiable {
    var id: WindowLocation {
        WindowLocation(kind: kind, identity: content.identity)
    }
}

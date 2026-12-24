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
    let content: any PublishedContent & Sendable

    /// Kind of the content.
    let kind: ContentKind
}

extension SearchResult: Identifiable {
    var id: ContentLocation {
        ContentLocation(kind: kind, uid: content.uid)
    }
}

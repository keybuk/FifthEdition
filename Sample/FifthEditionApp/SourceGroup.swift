//
//  SourceGroup.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition
import Foundation

/// Content published in the same source, in the order it is printed.
struct SourceGroup<Content: PublishedContent> {
    /// Content of the source, sorted by page.
    let contents: [Content]

    /// Name of the book or adventure, or ``source`` when it isn't known.
    let name: String

    /// Source identifier that the content comes from.
    let source: String
}

extension SourceGroup: Equatable where Content: Equatable {}

extension SourceGroup: Hashable where Content: Hashable {}

extension SourceGroup: Identifiable {
    var id: String {
        source
    }
}

extension SourceGroup: Sendable where Content: Sendable {}

extension Sequence where Element: PublishedContent {
    /// Groups this content by source.
    ///
    /// Content on the same page is sorted by name, and content without a page follows the rest.
    /// - Parameter names: Names of books and adventures, by source identifier.
    /// - Returns: Groups sorted by name.
    func groupedBySource(names: [String: String]) -> [SourceGroup<Element>] {
        Dictionary(grouping: self, by: \.source)
            .map { source, contents in
                let contents = contents.sorted { lhs, rhs in
                    switch (lhs.page, rhs.page) {
                    case let (lhsPage?, rhsPage?) where lhsPage != rhsPage: lhsPage < rhsPage
                    case (_?, nil): true
                    case (nil, _?): false
                    default: lhs.name.localizedStandardCompare(rhs.name) == .orderedAscending
                    }
                }
                return SourceGroup(contents: contents, name: names[source] ?? source, source: source)
            }
            .sorted { $0.name.localizedStandardCompare($1.name) == .orderedAscending }
    }
}

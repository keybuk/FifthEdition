//
//  SourceGroup.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition
import Foundation

/// Content published in the same source, in the order it is printed.
struct SourceGroup<Content> {
    /// Content of the source, sorted by page.
    let contents: [Content]

    /// Source that the content comes from.
    let source: Source
}

extension SourceGroup: Equatable where Content: Equatable {}

extension SourceGroup: Hashable where Content: Hashable {}

extension SourceGroup: Identifiable {
    var id: String {
        source.id
    }
}

extension SourceGroup: Sendable where Content: Sendable {}

/// Where content is printed in its source.
private struct PrintedPosition: Equatable, Sendable {
    /// Name of the content.
    let name: String

    /// Page that the content is printed on, or `nil` when it has none.
    let page: Page?
}

extension PrintedPosition: Comparable {
    /// Orders by page, with content that doesn't have one following the rest, and then by name.
    static func < (lhs: Self, rhs: Self) -> Bool {
        switch (lhs.page, rhs.page) {
        case let (page?, otherPage?) where page != otherPage: page < otherPage
        case (_?, nil): true
        case (nil, _?): false
        default: lhs.name.localizedStandardCompare(rhs.name) == .orderedAscending
        }
    }
}

private extension PublishedContent {
    /// Where the content is printed.
    var position: PrintedPosition {
        PrintedPosition(name: name, page: page)
    }
}

private extension SearchResult {
    /// Where the content is printed.
    var position: PrintedPosition {
        PrintedPosition(name: content.name, page: page)
    }
}

extension Sequence<SourceGroup<SearchResult>> {
    /// Merges the groups that have the same source.
    /// - Returns: Groups sorted by name.
    func mergedBySource() -> [Element] {
        Dictionary(grouping: self, by: \.source)
            .map { source, groups in
                SourceGroup(
                    contents: groups.flatMap(\.contents).sorted { $0.position < $1.position },
                    source: source,
                )
            }
            .sorted { $0.source.name.localizedStandardCompare($1.source.name) == .orderedAscending }
    }
}

extension Sequence where Element: PublishedContent {
    /// Groups this content by source.
    ///
    /// Content on the same page is sorted by name, and content without a page follows the rest.
    /// - Parameter sources: Books and adventures, by source identifier.
    /// - Returns: Groups sorted by name.
    func groupedBySource(_ sources: [String: Source]) -> [SourceGroup<Element>] {
        Dictionary(grouping: self, by: \.source)
            .map { source, contents in
                SourceGroup(
                    contents: contents.sorted { $0.position < $1.position },
                    source: sources[source] ?? Source(id: source, name: source, published: nil),
                )
            }
            .sorted { $0.source.name.localizedStandardCompare($1.source.name) == .orderedAscending }
    }
}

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

private extension PublishedContent {
    /// Returns whether this content is printed before other content of the same source.
    ///
    /// Content on the same page is sorted by name, and content without a page follows the rest.
    /// - Parameter other: Content to compare with.
    /// - Returns: `true` if this content comes first.
    func isPrinted(before other: any PublishedContent) -> Bool {
        switch (page, other.page) {
        case let (page?, otherPage?) where page != otherPage: page < otherPage
        case (_?, nil): true
        case (nil, _?): false
        default: name.localizedStandardCompare(other.name) == .orderedAscending
        }
    }
}

extension Sequence<SourceGroup<SearchResult>> {
    /// Merges the groups that have the same source.
    /// - Returns: Groups sorted by name.
    func mergedBySource() -> [Element] {
        Dictionary(grouping: self, by: \.source)
            .map { source, groups in
                SourceGroup(
                    contents: groups.flatMap(\.contents).sorted { $0.content.isPrinted(before: $1.content) },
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
                    contents: contents.sorted { $0.isPrinted(before: $1) },
                    source: sources[source] ?? Source(id: source, name: source, published: nil),
                )
            }
            .sorted { $0.source.name.localizedStandardCompare($1.source.name) == .orderedAscending }
    }
}

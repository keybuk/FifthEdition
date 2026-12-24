//
//  Source.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/23/26.
//

import Foundation

/// Book or adventure that content is published in.
struct Source: Equatable, Hashable, Sendable {
    /// Source identifier that the content comes from.
    let id: String

    /// Name of the book or adventure, or ``id`` when it isn't known.
    let name: String

    /// Date of publication, or `nil` when it isn't known.
    let published: Date?
}

extension Source: Comparable {
    /// Orders by date of publication, with sources that don't have one following the rest, and then by name.
    static func < (lhs: Self, rhs: Self) -> Bool {
        let (lhsPublished, rhsPublished) = (lhs.published ?? .distantFuture, rhs.published ?? .distantFuture)
        guard lhsPublished == rhsPublished else { return lhsPublished < rhsPublished }

        return switch lhs.name.localizedStandardCompare(rhs.name) {
        case .orderedAscending: true
        case .orderedDescending: false
        case .orderedSame: lhs.id < rhs.id
        }
    }
}

extension Source: Identifiable {}

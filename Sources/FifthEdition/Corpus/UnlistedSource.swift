//
//  UnlistedSource.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import MemberwiseInit

/// Information about a source that is neither a book nor an adventure.
///
/// Most sources are a ``Book`` or an ``Adventure``, which carry their own names and dates. The rest, such as box
/// sets, dice sets, and online supplements, are available through ``UnlistedSources``.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct UnlistedSource: Equatable, Hashable, Sendable {
    /// Name of the source.
    public var name: String

    /// Source identifier.
    public var source: String

    /// Date of publication, where known.
    public var published: Date?
}

public extension UnlistedSource {
    /// Edition of the rules that the source is for, or `nil` when its date of publication isn't known.
    var edition: Edition? {
        if let published { Edition(published: published) } else { nil }
    }
}

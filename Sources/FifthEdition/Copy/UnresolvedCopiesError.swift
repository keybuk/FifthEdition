//
//  UnresolvedCopiesError.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Error decoding copies of content, or that apply templates, that neither the file nor the configuration holds.
///
/// The error lists every missing parent and template at once, so that one more decode with them added resolves every
/// copy.
@MemberwiseInit(.public)
public struct UnresolvedCopiesError: Error, Equatable, Hashable, Sendable {
    /// Identities of the missing parents.
    @Init(label: "_")
    public var uids: Set<UID> = []

    /// Identities of the missing templates.
    public var templates: Set<UID> = []
}

extension UnresolvedCopiesError {
    /// Adds the parents and templates that another error lists.
    /// - Parameter other: Error to add from.
    mutating func formUnion(_ other: Self) {
        uids.formUnion(other.uids)
        templates.formUnion(other.templates)
    }
}

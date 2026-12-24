//
//  UnresolvedCopiesError.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Error decoding copies of content that neither the file nor the configuration holds.
///
/// The error lists every missing parent at once, so that one more decode with them added resolves every copy.
@MemberwiseInit(.public)
public struct UnresolvedCopiesError: Error, Equatable, Hashable, Sendable {
    /// Identities of the missing parents.
    @Init(label: "_")
    public var uids: Set<UID>
}

//
//  CopyDecodingConfiguration.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Configuration for decoding content that may be a copy of content in another file.
///
/// Copies of content in the same file need nothing more. The caller finds the parents of the others, usually from the
/// ``UnresolvedCopiesError`` that decoding without them throws, and supplies them here.
@MemberwiseInit(.public)
public struct CopyDecodingConfiguration<Content: CopyableContent & Sendable>: Sendable {
    /// Content from other files that copies may start from, by identity.
    @Init(label: "_")
    public var parents: [UID: Content] = [:]
}

extension CopyDecodingConfiguration: Equatable where Content: Equatable {}

extension CopyDecodingConfiguration: Hashable where Content: Hashable {}

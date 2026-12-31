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
/// ``UnresolvedCopiesError`` that decoding without them throws, and supplies them here, along with any templates.
@MemberwiseInit(.public)
public struct CopyDecodingConfiguration<Content: CopyableContent & Sendable>: Sendable {
    /// Content from other files that copies may start from, by the identifier that copies name.
    @Init(label: "_")
    public var parents: [Content.Identifier: Content] = [:]

    /// Templates that copies may apply, by identity.
    public var templates: [UID: Content.Template] = [:]

    /// Edition of each source, for the content that doesn't say which it is for.
    public var editions: SourceEditions
}

extension CopyDecodingConfiguration: Equatable where Content: Equatable {}

extension CopyDecodingConfiguration: Hashable where Content: Hashable {}

extension CopyDecodingConfiguration where Content: CopyResolvable {
    /// Adds content to the parents, keeping any already held with the same identity.
    /// - Parameter contents: Content that copies may start from. Any of another type is ignored.
    mutating func addParents(_ contents: [any CodableContent]) {
        let contents = contents.compactMap { $0 as? Content }
        parents.merge(contents.map { ($0.identifier, $0) }) { held, _ in held }
    }
}

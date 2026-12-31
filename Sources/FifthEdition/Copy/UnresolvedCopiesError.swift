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
/// copy. Parents are listed by kind, because a container may hold several kinds of content, each with parents of its
/// own.
///
/// ```swift
/// do {
///     items = try decoder.decode(
///         Items.self,
///         from: itemsData,
///         configuration: Items.emptyConfiguration(editions: editions),
///     )
/// } catch let error as UnresolvedCopiesError {
///     let missingItems = error.parents[.item, default: []]
///     let missingGroups = error.parents[.itemGroup, default: []]
///     // ...
/// }
/// ```
@MemberwiseInit(.public)
public struct UnresolvedCopiesError: Error, Equatable, Hashable, Sendable {
    /// Identities of the missing parents, by kind.
    ///
    /// The kind is that of the ``ContentCollection`` that the parent belongs in, such as `.itemGroup` for the parent of
    /// a group of items. A species that a subspecies belongs to is listed with the species. A kind that is missing no
    /// parents is not listed.
    @Init(label: "_")
    public var parents: [Entity: Set<UID>] = [:]

    /// Sources of the missing parents, by kind.
    ///
    /// Use these to find the files that hold the parents. The sources of ``templates`` are not included.
    public var sources: [Entity: Set<String>] {
        parents.mapValues { Set($0.map(\.source)) }
    }

    /// Identities of the missing templates.
    public var templates: Set<UID> = []
}

extension UnresolvedCopiesError {
    /// Adds the parents and templates that another error lists.
    /// - Parameter other: Error to add from.
    mutating func formUnion(_ other: Self) {
        parents.merge(other.parents) { $0.union($1) }
        templates.formUnion(other.templates)
    }
}

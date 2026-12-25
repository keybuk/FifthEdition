//
//  Meta.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/25/26.
//

import MemberwiseInit

/// Metadata.
@MemberwiseInit(.public)
public struct Meta: Equatable, Hashable, Sendable {
    /// Dependencies.
    ///
    /// Values are a set of sources that this depends on. For example if `dependencies[.creature] = ["MM"]` then this
    /// source depends on creatures from the "MM" bestiary.
    public var dependencies: [Entity: Set<String>] = [:]

    /// Internal copies.
    ///
    /// Entities that are copied from within the current source.
    public var internalCopies: Set<Entity> = []

    /// Other sources to be loaded.
    ///
    /// Values are map from sources to be loaded to other sources from that source to search for. For example,
    /// if `otherSources[.creature] = ["MM": "CoS"]` then creatures in the "MM" bestiary with a "CoS" entry in
    /// ``Creature/otherSources`` should be included.
    public var otherSources: [Entity: [String: String]] = [:]
}

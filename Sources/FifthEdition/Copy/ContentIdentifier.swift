//
//  ContentIdentifier.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

/// Identifier that a ``Copy`` names its parent by.
///
/// Most content is identified by its name and source, as a ``UID``. Content that may share both with other content has
/// an identifier with more to it, such as ``Deity/Identifier``.
public protocol ContentIdentifier: Decodable, Equatable, Hashable, Sendable {
    /// Name and source that are part of the identifier.
    var uid: UID { get }
}

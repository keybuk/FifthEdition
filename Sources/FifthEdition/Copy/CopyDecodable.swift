//
//  CopyDecodable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

/// Content that decodes as a copy of other content.
///
/// A container decodes an array of these with ``decodeCopies(_:forKey:configuration:)``, which finds the parent of each
/// copy, and has the content take the properties it leaves out from the parent before it makes its changes.
/// ``Creature``
/// has more to its copies, with templates and variables, and decodes them itself.
protocol CopyDecodable: CopyableContent, Decodable, PublishedContent {
    /// Coding keys of the content.
    associatedtype CodingKeys: CaseIterable, CodingKey, Hashable

    /// Content this was copied from, or `nil` when it is not a copy.
    var copyOf: UID? { get set }

    /// Makes the changes to one property.
    /// - Parameters:
    ///   - key: Key of the property.
    ///   - container: Container that holds the changes, under the key of the property that each is for.
    /// - Throws: `DecodingError` when the changes aren't valid or the property has none, and ``CopyError`` when a
    ///   change can't be made.
    mutating func change(_ key: CodingKeys, from container: KeyedDecodingContainer<CodingKeys>) throws

    /// Takes the value of a key that a copy leaves out from the content it copies.
    /// - Parameters:
    ///   - key: Key that the copy leaves out.
    ///   - parent: Content that the copy starts from.
    mutating func inherit(_ key: CodingKeys, from parent: Self)
}

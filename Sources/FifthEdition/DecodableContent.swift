//
//  DecodableContent.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

/// Common properties of content that can be decoded from a container.
///
/// These are enough to store content by its kind and identity, and to find it again. A ``Book`` or an ``Adventure`` has
/// no more than these in common with other content. Content that is published inside one is ``PublishedContent``, which
/// adds where it is printed.
///
/// All content can be encoded, so an app can keep each piece of it in a store of its own, and later decode it by the
/// ``ContentCollection/type`` of the collection that it came from. See <doc:Parsing#Storing-Content>.
public protocol DecodableContent: Codable, Equatable, Hashable, Sendable {
    /// Kind of content that this is.
    static var entity: Entity { get }

    /// Name of the content.
    var name: String { get set }

    /// Source identifier this content comes from.
    var source: String { get set }
}

public extension DecodableContent {
    /// Identifier used to refer to this content.
    var uid: UID {
        UID(name, source: source)
    }
}

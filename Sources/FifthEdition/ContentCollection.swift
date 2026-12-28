//
//  ContentCollection.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

/// Collection of one kind of content in a container.
///
/// A container may hold several kinds of content, each in a property of its own. A collection pairs the key path of the
/// property with the kind of content in it, so that all of them can be handled in the same way.
///
/// ```swift
/// let collection = ContentCollection(\Items.groups, entity: .itemGroup)
/// for item in collection.content(of: items) {
///     // ...
/// }
/// ```
public struct ContentCollection<Container>: Sendable {
    /// Kind of the content.
    ///
    /// This differs from the ``DecodableContent/entity`` of ``type`` when the container holds a more specific kind,
    /// such as the groups of items in ``Items/groups``.
    public let entity: Entity

    /// Closure that returns the content of a container, with its type erased.
    private let erasedContent: @Sendable (Container) -> [any DecodableContent]

    /// Key path of the property of the container that holds the content.
    public let keyPath: PartialKeyPath<Container> & Sendable

    /// Type of the content.
    public let type: any DecodableContent.Type

    /// Creates a collection.
    ///
    /// - Parameters:
    ///   - keyPath: Key path of the property of the container that holds the content.
    ///   - entity: Kind of the content, when it differs from the kind of its type.
    public init<Content: DecodableContent>(
        _ keyPath: KeyPath<Container, [Content]> & Sendable,
        entity: Entity = Content.entity,
    ) {
        self.entity = entity
        erasedContent = { $0[keyPath: keyPath] }
        self.keyPath = keyPath
        type = Content.self
    }

    /// Returns the content of the collection.
    ///
    /// - Parameters:
    ///   - container: Container that holds the content.
    ///
    /// - Returns: Content, in the order of the container.
    public func content(of container: Container) -> [any DecodableContent] {
        erasedContent(container)
    }
}

extension ContentCollection: Equatable {
    public static func == (lhs: Self, rhs: Self) -> Bool {
        // The type of the content and the closure follow from the key path, so they are not compared.
        lhs.keyPath == rhs.keyPath && lhs.entity == rhs.entity
    }
}

extension ContentCollection: Hashable {
    public func hash(into hasher: inout Hasher) {
        hasher.combine(keyPath)
        hasher.combine(entity)
    }
}

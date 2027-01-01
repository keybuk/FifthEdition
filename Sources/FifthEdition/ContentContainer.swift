//
//  ContentContainer.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

/// Container of content, decoded from a data file.
///
/// Each container says where its data files are found, and what kinds of content they hold, so that all of them can be
/// loaded in the same way.
///
/// ```swift
/// func load<Container: ContentContainer & Decodable>(_: Container.Type, from data: Data) throws {
///     let container = try decoder.decode(Container.self, from: data)
///     for collection in Container.collections {
///         for content in collection.content(of: container) {
///             // Store the content by collection.entity and content.uid.
///         }
///     }
/// }
/// ```
///
/// This leaves out some copies from containers of content that may be a ``Copy``, such as ``Bestiary``. Those conform
/// to ``CopyableContentContainer``, which can resolve them. See <doc:Parsing> for more, including the versions and
/// variants of content.
public protocol ContentContainer: Sendable {
    /// Collections of content in the container.
    static var collections: [ContentCollection<Self>] { get }

    /// Where the data files of the container are found.
    ///
    /// Some of the ``collections`` may be in other files, so use the ``ContentCollection/location`` of each to find all
    /// of them.
    static var location: ContentLocation { get }
}

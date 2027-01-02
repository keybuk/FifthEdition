//
//  ContentContainer.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

/// Container of content, decoded from a data file.
///
/// Each container says what kinds of content it holds, and where the data files of each are found, so that all of them
/// can be loaded in the same way.
///
/// ```swift
/// func store<Container: ContentContainer>(_ container: Container) {
///     for collection in Container.collections {
///         for content in collection.content(of: container) {
///             // Store the content by collection.entity and content.uid.
///         }
///     }
/// }
/// ```
///
/// Most conform to ``PublishedContentContainer`` as well, or to ``CopyableContentContainer`` when their content may be
/// a ``Copy``, which say how to decode them. See <doc:Parsing> for more, including the versions and variants of
/// content.
public protocol ContentContainer: Sendable {
    /// Collections of content in the container.
    ///
    /// Use the ``ContentCollection/location`` of each to find all of the data files of the container.
    static var collections: [ContentCollection<Self>] { get }
}

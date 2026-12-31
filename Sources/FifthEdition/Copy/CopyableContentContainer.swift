//
//  CopyableContentContainer.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Foundation

/// Container of content that may be copies of content in other files.
///
/// Decoding one with a configuration resolves every ``Copy``, or throws ``UnresolvedCopiesError`` when a parent is
/// missing. Start from ``emptyConfiguration``, add the content of the files that the error asks for, and try again. The
/// same code does this for every container:
///
/// ```swift
/// func decode<Container: CopyableContentContainer>(_: Container.Type, from data: Data) throws -> Container {
///     var configuration = Container.emptyConfiguration(editions: editions)
///     var previousError: UnresolvedCopiesError?
///     while true {
///         do {
///             return try decoder.decode(Container.self, from: data, configuration: configuration)
///         } catch let error as UnresolvedCopiesError where error != previousError {
///             previousError = error
///             for container: Container in try containers(holding: error.sources) {
///                 container.addParents(to: &configuration)
///             }
///         }
///     }
/// }
/// ```
///
/// The same error twice in a row means that the parents can't be found. ``Bestiary`` and ``LegendaryGroups`` also apply
/// templates, so need to start from a configuration that holds those of ``CreatureTemplates``. See
/// <doc:Parsing#Resolving-Copies> for more.
///
/// > Warning: These containers can be decoded without a configuration too, which leaves out the copies whose parents
/// > are in other files. Don't overload a function for both `ContentContainer & Decodable` and
/// > `CopyableContentContainer`: Swift chooses the first for a container that is both, and copies go missing without an
/// > error. Give the two functions different names.
public protocol CopyableContentContainer: ContentContainer, DecodableWithConfiguration
    where DecodingConfiguration: Sendable
{
    /// Returns a configuration that holds no parents or templates.
    /// - Parameter editions: Edition of each source, for the content that doesn't say which it is for.
    /// - Returns: The configuration.
    static func emptyConfiguration(editions: SourceEditions) -> DecodingConfiguration

    /// Adds content to the parents that a configuration holds.
    ///
    /// Use this for content that was decoded earlier and stored apart from its container. The configuration keeps any
    /// parent that it already holds with the same identity. Content of a kind that the container doesn't hold is
    /// ignored.
    ///
    /// - Parameters:
    ///   - contents: Content that copies may start from.
    ///   - entity: Kind of the content, as given by one of the ``ContentContainer/collections``.
    ///   - configuration: Configuration to add to.
    static func addParents(
        _ contents: [any CodableContent],
        of entity: Entity,
        to configuration: inout DecodingConfiguration,
    )
}

public extension CopyableContentContainer {
    /// Adds the content of the container, including versions, to the parents that a configuration holds.
    ///
    /// The configuration keeps any parent that it already holds with the same identity.
    ///
    /// - Parameter configuration: Configuration to add to.
    func addParents(to configuration: inout DecodingConfiguration) {
        for collection in Self.collections {
            Self.addParents(collection.content(of: self), of: collection.entity, to: &configuration)
        }
    }
}

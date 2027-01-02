//
//  Classes.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import MemberwiseInit

/// Classes of characters, their subclasses, and the features of both.
///
/// Each class is parsed as a ``CharacterClass`` and available through the ``classes`` property, and each subclass as a
/// ``Subclass`` through the ``subclasses`` property. Both hold the identifiers of the features they give, which are
/// parsed as a ``ClassFeature`` through the ``classFeatures`` property, and a ``SubclassFeature`` through the
/// ``subclassFeatures`` property. The lore and images of classes are in the ``classFluff`` property, and those of
/// subclasses in the ``subclassFluff`` property.
///
/// ## Parsing
/// The collection of classes in the 5etools data can be obtained by parsing the files at ``location``. See
/// <doc:Parsing> for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .indexed(indexPath, basePath) = Classes.location {
///     let indexData = try Data(contentsOf: sourceURL.appending(path: indexPath))
///     let index = try decoder.decode(Index.self, from: indexData)
///
///     for path in index.entries.values {
///         let classesURL = sourceURL.appending(path: basePath).appending(path: path)
///         let classesData = try Data(contentsOf: classesURL)
///         let classes = try decoder.decode(
///             Classes.self,
///             from: classesData,
///             configuration: configuration,
///         )
///
///         // ...
///     }
/// }
/// ```
///
/// The fluff of each class is in another file, which also decodes to this container. The index of those is at
/// ``fluffLocation``. A subclass may use the fluff of another, usually that of the legacy edition. Decoding it then
/// needs that fluff in the configuration, and gives the subclass fluff of its own in ``subclassFluff``.
///
/// ## Copies
/// A class, subclass, feature of either, or fluff may be a ``Copy`` of another, its parent, which is often in another
/// file. Decoding with a ``DecodingConfiguration`` resolves every copy, or throws ``UnresolvedCopiesError`` when
/// neither the file nor the configuration holds its parent. See <doc:Parsing#Resolving-Copies> for more.
///
/// ## Versions
/// A class or subclass may have versions. Each is a complete class or subclass, and follows the one that it is a
/// version of.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Classes: Encodable, Equatable, Hashable, Sendable {
    /// Collection of classes.
    public var classes: [CharacterClass] = []

    /// Collection of subclasses.
    public var subclasses: [Subclass] = []

    /// Collection of the features of classes.
    public var classFeatures: [ClassFeature] = []

    /// Collection of the features of subclasses.
    public var subclassFeatures: [SubclassFeature] = []

    /// Lore about classes, and images of them.
    public var classFluff: [Fluff<CharacterClass>] = []

    /// Lore about subclasses, and images of them.
    public var subclassFluff: [Fluff<Subclass>] = []

    /// Metadata.
    public var meta: Meta?
}

extension Classes: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.classes, location: location),
        .init(\.subclasses, location: location),
        .init(\.classFeatures, location: location),
        .init(\.subclassFeatures, location: location),
        .init(\.classFluff, location: fluffLocation),
        .init(\.subclassFluff, location: fluffLocation),
    ]

    /// Where the data files of the ``classFluff`` and ``subclassFluff`` are found.
    public static let fluffLocation: ContentLocation = .indexed(
        indexPath: "data/class/fluff-index.json",
        basePath: "data/class",
    )

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .indexed(indexPath: "data/class/index.json", basePath: "data/class")
}

extension Classes: CopyableContentContainer {
    /// Returns a configuration that holds no parents or templates.
    /// - Parameter editions: Edition of each source, for the content that doesn't say which it is for.
    /// - Returns: The configuration.
    public static func emptyConfiguration(editions: SourceEditions) -> DecodingConfiguration {
        DecodingConfiguration(editions: editions)
    }

    /// Adds content to the parents that a configuration holds.
    ///
    /// The configuration keeps any parent that it already holds with the same identity. Content of a kind that the
    /// container doesn't hold is ignored.
    ///
    /// - Parameters:
    ///   - contents: Content that copies may start from.
    ///   - entity: Kind of the content, as given by one of the ``collections``.
    ///   - configuration: Configuration to add to.
    public static func addParents(
        _ contents: [any CodableContent],
        of entity: Entity,
        to configuration: inout DecodingConfiguration,
    ) {
        switch entity {
        case .class: configuration.classes.addParents(contents)
        case .subclass: configuration.subclasses.addParents(contents)
        case .classFeature: configuration.classFeatures.addParents(contents)
        case .subclassFeature: configuration.subclassFeatures.addParents(contents)
        case .classFluff: configuration.classFluff.addParents(contents)
        case .subclassFluff: configuration.subclassFluff.addParents(contents)
        default: break
        }
    }
}

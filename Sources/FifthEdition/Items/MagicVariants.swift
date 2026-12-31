//
//  MagicVariants.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Magic variants of mundane items.
///
/// Each variant is parsed as a ``MagicVariant`` and available through the ``variants`` property.
///
/// ## Parsing
/// The collection of magic variants in the 5etools data can be obtained by parsing the file at ``location``. See
/// <doc:Parsing> for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = MagicVariants.location {
///     let magicVariantsData = try Data(contentsOf: sourceURL.appending(path: path))
///     let magicVariants = try decoder.decode(
///         MagicVariants.self,
///         from: magicVariantsData,
///         configuration: MagicVariants.emptyConfiguration(editions: editions),
///     )
///
///     // ...
/// }
/// ```
///
/// ## Copies
/// A magic variant may be a ``Copy`` of another, its parent. Decoding with a ``CopyDecodingConfiguration`` resolves
/// every copy, or throws ``UnresolvedCopiesError`` when neither the file nor the configuration holds its parent. No
/// copy in the 5etools data has a parent in another file, so an empty configuration is enough. Decoding without one
/// leaves out any copy whose parent is not in the file. See <doc:Parsing#Resolving-Copies> for more.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct MagicVariants: Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/magicvariants.json"

    /// Collection of magic variants.
    @Init(label: "_")
    public var variants: [MagicVariant]

    /// Tables of treasure that items with magic are in, by the identifiers of the items.
    public var lootTables: [UID: Set<UID>] = [:]

    /// Metadata.
    public var meta: Meta?
}

extension MagicVariants: ExpressibleByArrayLiteral {
    /// Initialize ``variants`` from an array literal.
    public init(arrayLiteral elements: MagicVariant...) {
        self.init(elements)
    }
}

extension MagicVariants: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [.init(\.variants)]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}

extension MagicVariants: CopyableContentContainer {
    /// Returns a configuration that holds no parents or templates.
    /// - Parameter editions: Edition of each source, for the content that doesn't say which it is for.
    /// - Returns: The configuration.
    public static func emptyConfiguration(editions: SourceEditions) -> CopyDecodingConfiguration<MagicVariant> {
        CopyDecodingConfiguration<MagicVariant>(editions: editions)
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
        to configuration: inout CopyDecodingConfiguration<MagicVariant>,
    ) {
        guard entity == .magicVariant else { return }
        configuration.addParents(contents)
    }
}

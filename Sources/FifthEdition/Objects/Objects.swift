//
//  Objects.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Objects that can be damaged or put to use.
///
/// Each object is parsed as an ``Object`` and available through the ``object`` property.
///
/// ## Parsing
/// The collection of objects in the 5etools data can be obtained by parsing ``jsonPath``.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// let objectsURL = sourceURL.appending(path: Objects.jsonPath)
/// let objectsData = try Data(contentsOf: objectsURL)
/// let objects = try decoder.decode(Objects.self, from: objectsData)
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Objects: Codable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/objects.json"

    /// Collection of objects.
    @Init(label: "_")
    public var object: [Object]

    /// Metadata.
    public var meta: Meta?
}

extension Objects: ExpressibleByArrayLiteral {
    /// Initialize ``object`` from an array literal.
    public init(arrayLiteral elements: Object...) {
        self.init(elements)
    }
}

extension Objects: ContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [.init(\.object)]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}

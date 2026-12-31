//
//  Actions.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import MemberwiseInit

/// Rules for actions.
///
/// Rules for actions are parsed as ``Action/Rules`` and available through the ``actions`` property.
///
/// ## Parsing
/// The collection of rules for actions in the 5etools data can be obtained by parsing the file at ``location``. See
/// <doc:Parsing> for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = Actions.location {
///     let actionsData = try Data(contentsOf: sourceURL.appending(path: path))
///     let actions = try decoder.decode(Actions.self, from: actionsData, configuration: editions)
///
///     // ...
/// }
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Actions: Encodable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/actions.json"

    /// Collection of rules for actions.
    @Init(label: "_")
    public var actions: [Action.Rules]

    /// Metadata.
    public var meta: Meta?
}

extension Actions: ExpressibleByArrayLiteral {
    /// Initialize ``actions`` from an array literal.
    public init(arrayLiteral elements: Action.Rules...) {
        self.init(elements)
    }
}

extension Actions: PublishedContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [.init(\.actions)]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}

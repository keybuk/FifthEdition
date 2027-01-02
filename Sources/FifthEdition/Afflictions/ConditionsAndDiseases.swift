//
//  ConditionsAndDiseases.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import MemberwiseInit

/// Rules for conditions, diseases, and statuses.
///
/// Rules for conditions are parsed as ``Condition/Rules`` and available through the ``conditions`` property, rules
/// for diseases as ``Disease/Rules`` through the ``diseases`` property, and rules for statuses as ``Status/Rules``
/// through the ``statuses`` property. The lore and images of each are in the ``conditionFluff``, ``diseaseFluff`` and
/// ``statusFluff`` properties.
///
/// ## Parsing
/// The collection of rules for conditions, diseases, and statuses in the 5etools data can be obtained by parsing the
/// file at ``location``. See <doc:Parsing> for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = ConditionsAndDiseases.location {
///     let conditionsData = try Data(contentsOf: sourceURL.appending(path: path))
///     let conditions = try decoder.decode(ConditionsAndDiseases.self, from: conditionsData, configuration: editions)
///
///     // ...
/// }
/// ```
///
/// The fluff is in another file, at ``fluffLocation``, which also decodes to this container. Some of it may be a
/// ``Copy`` of other fluff in the same file.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct ConditionsAndDiseases: Encodable, Equatable, Hashable, Sendable {
    /// Collection of rules for conditions.
    public var conditions: [Condition.Rules] = []

    /// Collection of rules for diseases.
    public var diseases: [Disease.Rules] = []

    /// Collection of rules for statuses.
    public var statuses: [Status.Rules] = []

    /// Lore about conditions, and images of them.
    public var conditionFluff: [Fluff<Condition.Rules>] = []

    /// Lore about diseases, and images of them.
    public var diseaseFluff: [Fluff<Disease.Rules>] = []

    /// Lore about statuses, and images of them.
    public var statusFluff: [Fluff<Status.Rules>] = []

    /// Metadata.
    public var meta: Meta?
}

extension ConditionsAndDiseases: PublishedContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.conditions, location: location),
        .init(\.diseases, location: location),
        .init(\.statuses, location: location),
        .init(\.conditionFluff, location: fluffLocation),
        .init(\.diseaseFluff, location: fluffLocation),
        .init(\.statusFluff, location: fluffLocation),
    ]

    /// Where the data file of the ``conditionFluff``, ``diseaseFluff`` and ``statusFluff`` is found.
    public static let fluffLocation: ContentLocation = .shared(path: "data/fluff-conditionsdiseases.json")

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: "data/conditionsdiseases.json")
}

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
/// through the ``statuses`` property.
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
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct ConditionsAndDiseases: Encodable, Equatable, Hashable, Sendable {
    /// Relative path of the data file within the 5etools source archive.
    public static let jsonPath: String = "data/conditionsdiseases.json"

    /// Collection of rules for conditions.
    public var conditions: [Condition.Rules]

    /// Collection of rules for diseases.
    public var diseases: [Disease.Rules]

    /// Collection of rules for statuses.
    public var statuses: [Status.Rules]
}

extension ConditionsAndDiseases: PublishedContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.conditions),
        .init(\.diseases),
        .init(\.statuses),
    ]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: jsonPath)
}

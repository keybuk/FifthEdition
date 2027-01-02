//
//  CreatureTemplates.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import MemberwiseInit

/// Templates that turn creatures into other kinds of creature.
///
/// Templates are parsed as ``CreatureTemplate`` and available through the ``templates`` property. Templates that copy
/// other templates in the file are resolved while parsing. Those for the lairs of creatures are parsed as
/// ``LegendaryGroupTemplate`` and available through the ``legendaryGroupTemplates`` property.
///
/// ## Parsing
/// The collection of templates in the 5etools data can be obtained by parsing the file at ``location``, and supplied to
/// a bestiary whose copies apply them. See <doc:Parsing> for how to load every container in the same way.
///
/// ```swift
/// let decoder = JSONDecoder()
///
/// if case let .shared(path) = CreatureTemplates.location {
///     let templatesData = try Data(contentsOf: sourceURL.appending(path: path))
///     let templates = try decoder.decode(CreatureTemplates.self, from: templatesData, configuration: editions)
///
///     var configuration = Bestiary.emptyConfiguration(editions: editions)
///     configuration.creatures.templates = templates.templates.reduce(into: [:]) { $0[$1.uid] = $1 }
///
///     // ...
/// }
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct CreatureTemplates: Equatable, Hashable, Sendable {
    /// Collection of templates.
    @Init(label: "_")
    public var templates: [CreatureTemplate]

    /// Collection of templates for the legendary groups of creatures.
    public var legendaryGroupTemplates: [LegendaryGroupTemplate] = []

    /// Metadata.
    public var meta: Meta?
}

extension CreatureTemplates: ExpressibleByArrayLiteral {
    /// Initialize ``templates`` from an array literal.
    public init(arrayLiteral elements: CreatureTemplate...) {
        self.init(elements)
    }
}

extension CreatureTemplates: PublishedContentContainer {
    /// Collections of content in the container.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.templates, location: location),
        .init(\.legendaryGroupTemplates, location: location),
    ]

    /// Where the data files of the container are found.
    public static let location: ContentLocation = .shared(path: "data/bestiary/template.json")
}

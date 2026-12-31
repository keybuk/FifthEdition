//
//  LegendaryGroupTemplate.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Template that turns the legendary group of a creature into that of another kind of creature.
///
/// A ``CreatureTemplate`` gives a dragon the traits of a shadow dragon, and this gives its lair the effects of one:
/// ```swift
/// let shadowLair = try dragonLair.applying(template.changes)
/// ```
///
/// Templates are collected in ``CreatureTemplates``.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct LegendaryGroupTemplate: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the template.
    @Init(label: "_")
    public var name: String

    // MARK: Source

    /// Source identifier this template comes from.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this template is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this template is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this template is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this template is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Where the template is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    /// Reference to the legendary group that the template comes from, as inline markup, see <doc:Markup>.
    public var origin: String?

    // MARK: Changes

    /// Changes that the template makes.
    public var changes: LegendaryGroup.Change = .init()
}

extension LegendaryGroupTemplate: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .legendaryGroupTemplate
}

extension LegendaryGroupTemplate: EditionStoring {}

//
//  CreatureTemplate.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import MemberwiseInit

/// Template that turns a creature into another kind of creature, such as a half-dragon or a zombie.
///
/// A template replaces some of a creature's values, and makes changes to others. A copy applies it by naming it in
/// ``Copy/templates``, and ``Creature/copy(name:source:preserving:applying:)`` applies it in code. Neither checks
/// that the creature meets the ``prerequisite``; ``Creature/meets(_:)`` does. Templates are collected in
/// ``CreatureTemplates``.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct CreatureTemplate: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the template.
    @Init(label: "_")
    public var name: String

    /// Other names of the template.
    public var alias: Set<String> = []

    // MARK: Source

    /// Source identifier this template comes from.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this template is present in SRD 5.1
    public var srd: Reference?

    /// Whether this template is present in SRD 5.2
    public var srd52: Reference?

    /// Whether this template is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this template is present in 5.5e/2024 Basic Rules
    public var basicRules2024: Reference?

    /// Where the template is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    /// Species or spell that the template comes from, such as ``MarkupReference/content(_:name:source:)`` of
    /// ``Entity/species``.
    public var origin: MarkupReference?

    // MARK: Changes

    /// Creatures that the template suits.
    public var prerequisite: Prerequisite = .init()

    /// Values that the template replaces, where the copy that applies it doesn't state them.
    public var replacements: Replacements = .init()

    /// Changes that the template makes, after those of the copy that applies it.
    public var changes: Creature.Change = .init()
}

extension CreatureTemplate: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .creatureTemplate
}

extension CreatureTemplate: EditionStoring {}

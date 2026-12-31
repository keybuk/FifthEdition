//
//  CharacterOption.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Option for creating a character, other than those that every character has.
///
/// Some adventures and settings offer these, such as the secrets of the characters of Icewind Dale.
///
/// ## Parsing
/// The collection of character options in the 5etools data is obtained by parsing ``CharacterOptions`` and iterating
/// the ``CharacterOptions/characterOptions`` collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct CharacterOption: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the option.
    public var name: String

    // MARK: Source

    /// Source identifier.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this character option is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this character option is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this character option is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this character option is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Other sources that the character option comes from.
    public var otherSources: Set<Citation> = []

    /// Sources that reference the character option.
    public var referenceSources: Set<String> = []

    /// Where the character option is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    // MARK: Stats

    /// Types of the option.
    public var types: Set<OptionType> = []

    /// Requirements that a character must meet to choose the option.
    ///
    /// The character needs to meet only one of them.
    public var prerequisites: [Prerequisite] = []

    // MARK: Entry

    /// Description of the option.
    public var entries: [Entry] = []

    // MARK: Media

    /// Whether there is lore about the character option.
    public var hasFluff: Bool = false

    /// Whether there are images of the character option.
    public var hasFluffImages: Bool = false
}

extension CharacterOption: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .characterOption
}

extension CharacterOption: EditionStoring {}

extension CharacterOption: FluffProviding {
    /// Kind of content that the fluff of a character creation option is.
    public static let fluffEntity: Entity = .characterOptionFluff
}

//
//  Homebrew+DecodingConfiguration.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import MemberwiseInit

public extension Homebrew {
    /// Content from other files that may be copied, for decoding ``Homebrew``.
    ///
    /// Homebrew says which edition its content is for, so the configurations need the edition of a source only for the
    /// content that the homebrew has from it.
    @MemberwiseInit(.public)
    struct DecodingConfiguration: Equatable, Hashable, Sendable {
        /// Creatures that may be copied, and templates that copies may apply, by their identifiers.
        public var creatures: Bestiary.DecodingConfiguration = .init(editions: [:])

        /// Legendary groups that may be copied, and templates that copies may apply, by their identifiers.
        public var legendaryGroups: LegendaryGroups.DecodingConfiguration = .init(editions: [:])

        /// Classes, subclasses, and the features of both, that may be copied, by their identifiers.
        public var classes: Classes.DecodingConfiguration = .init(editions: [:])

        /// Spells that may be copied, by their identifiers.
        public var spells: Spells.DecodingConfiguration = .init(editions: [:])

        /// Items, and groups of them, that may be copied, by their identifiers.
        public var items: Items.DecodingConfiguration = .init(editions: [:])

        /// Mundane items that may be copied, by their identifiers.
        public var baseItems: CopyDecodingConfiguration<Item> = .init(editions: [:])

        /// Magic variants that may be copied, by their identifiers.
        public var magicVariants: MagicVariants.DecodingConfiguration = .init(editions: [:])

        /// Backgrounds that may be copied, by their identifiers.
        public var backgrounds: Backgrounds.DecodingConfiguration = .init(editions: [:])

        /// Cults and boons that may be copied, by their identifiers.
        public var cultsAndBoons: CultsAndBoons.DecodingConfiguration = .init(editions: [:])

        /// Deities that may be copied, by their identifiers.
        public var deities: CopyDecodingConfiguration<Deity> = .init(editions: [:])

        /// Feats that may be copied, by their identifiers.
        public var feats: Feats.DecodingConfiguration = .init(editions: [:])

        /// Objects that may be copied, by their identifiers.
        public var objects: Objects.DecodingConfiguration = .init(editions: [:])

        /// Psionics that may be copied, by their identifiers.
        public var psionics: CopyDecodingConfiguration<Psionic> = .init(editions: [:])

        /// Species and subspecies that may be copied, and species that subspecies may belong to, by their identifiers.
        public var species: Taxonomy.DecodingConfiguration = .init(editions: [:])

        /// Recipes that may be copied, by their identifiers.
        public var recipes: Recipes.DecodingConfiguration = .init(editions: [:])

        /// Rewards that may be copied, by their identifiers.
        public var rewards: Rewards.DecodingConfiguration = .init(editions: [:])

        /// Vehicles, and upgrades to them, that may be copied, by their identifiers.
        public var vehicles: Vehicles.DecodingConfiguration = .init(editions: [:])

        /// Decks and cards that may be copied, by their identifiers.
        public var decks: Decks.DecodingConfiguration = .init(editions: [:])

        /// Bastion facilities that may be copied, by their identifiers.
        public var facilities: BastionFacilities.DecodingConfiguration = .init(editions: [:])
    }
}

public extension Homebrew.DecodingConfiguration {
    /// Creates a configuration that holds no parents or templates.
    /// - Parameter editions: Edition of each source, for content that is from another source than the homebrew.
    init(editions: SourceEditions) {
        self.init(
            creatures: .init(editions: editions),
            legendaryGroups: .init(editions: editions),
            classes: .init(editions: editions),
            spells: .init(editions: editions),
            items: .init(editions: editions),
            baseItems: .init(editions: editions),
            magicVariants: .init(editions: editions),
            backgrounds: .init(editions: editions),
            cultsAndBoons: .init(editions: editions),
            deities: .init(editions: editions),
            feats: .init(editions: editions),
            objects: .init(editions: editions),
            psionics: .init(editions: editions),
            species: .init(editions: editions),
            recipes: .init(editions: editions),
            rewards: .init(editions: editions),
            vehicles: .init(editions: editions),
            decks: .init(editions: editions),
            facilities: .init(editions: editions),
        )
    }
}

extension Homebrew: CopyableContentContainer {
    /// Returns a configuration that holds no parents or templates.
    /// - Parameter editions: Edition of each source, for content that is from another source than the homebrew.
    /// - Returns: The configuration.
    public static func emptyConfiguration(editions: SourceEditions = [:]) -> DecodingConfiguration {
        DecodingConfiguration(editions: editions)
    }

    /// Adds content to the parents that a configuration holds.
    ///
    /// The content can come from any container, or from other homebrew. The configuration keeps any parent that it
    /// already holds with the same identity. Content of a kind that can't be copied is ignored.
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
        // The books have no copies of mundane items, so no container adds them.
        if entity == .baseItem { configuration.baseItems.addParents(contents) }

        // Each container ignores the kinds of content that it doesn't hold.
        Bestiary.addParents(contents, of: entity, to: &configuration.creatures)
        LegendaryGroups.addParents(contents, of: entity, to: &configuration.legendaryGroups)
        Classes.addParents(contents, of: entity, to: &configuration.classes)
        Spells.addParents(contents, of: entity, to: &configuration.spells)
        Items.addParents(contents, of: entity, to: &configuration.items)
        MagicVariants.addParents(contents, of: entity, to: &configuration.magicVariants)
        Backgrounds.addParents(contents, of: entity, to: &configuration.backgrounds)
        CultsAndBoons.addParents(contents, of: entity, to: &configuration.cultsAndBoons)
        Deities.addParents(contents, of: entity, to: &configuration.deities)
        Feats.addParents(contents, of: entity, to: &configuration.feats)
        Objects.addParents(contents, of: entity, to: &configuration.objects)
        Psionics.addParents(contents, of: entity, to: &configuration.psionics)
        Taxonomy.addParents(contents, of: entity, to: &configuration.species)
        Recipes.addParents(contents, of: entity, to: &configuration.recipes)
        Rewards.addParents(contents, of: entity, to: &configuration.rewards)
        Vehicles.addParents(contents, of: entity, to: &configuration.vehicles)
        Decks.addParents(contents, of: entity, to: &configuration.decks)
        BastionFacilities.addParents(contents, of: entity, to: &configuration.facilities)
    }
}

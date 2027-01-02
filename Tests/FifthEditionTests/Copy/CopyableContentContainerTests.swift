//
//  CopyableContentContainerTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CopyableContentContainerTests {
    /// Decodes a container, adding the content of others as its copies need them.
    /// - Parameters:
    ///   - type: Type of the container.
    ///   - json: JSON of the container.
    ///   - others: Containers of other files, by the source of their content.
    /// - Returns: The decoded container.
    /// - Throws: Any error from decoding, including ``UnresolvedCopiesError`` when no other container helps.
    static func decode<Container: CopyableContentContainer>(
        _: Container.Type,
        from json: String,
        others: [String: Container],
    ) throws -> Container {
        var configuration = Container.emptyConfiguration(editions: [:])
        var previousError: UnresolvedCopiesError?
        while true {
            do {
                return try JSONDecoder().decode(Container.self, from: Data(json.utf8), configuration: configuration)
            } catch let error as UnresolvedCopiesError where error != previousError {
                previousError = error
                for source in Set(error.sources.values.joined()) {
                    others[source]?.addParents(to: &configuration)
                }
            }
        }
    }

    static let itemsJson = #"""
    {
        "item": [{"name": "Shiv", "source": "HB", "_copy": {"name": "Dagger", "source": "PHB"}}],
        "itemGroup": [{"name": "Shivs", "source": "HB", "_copy": {"name": "Daggers", "source": "DMG"}}]
    }
    """#

    @Test
    func `Copies of every kind are resolved from other containers`() throws {
        let items = try Self.decode(Items.self, from: Self.itemsJson, others: [
            "PHB": Items(items: [Item(name: "Dagger", source: "PHB", weight: .pounds(1))]),
            "DMG": Items(groups: [Item(name: "Daggers", source: "DMG", weight: .pounds(2))]),
        ])
        #expect(items.items.map(\.weight) == [.pounds(1)])
        #expect(items.groups.map(\.weight) == [.pounds(2)])
    }

    @Test
    func `Parents that no container holds are listed`() {
        #expect(throws: UnresolvedCopiesError([.itemGroup: ["Daggers|DMG"]])) {
            try Self.decode(Items.self, from: Self.itemsJson, others: [
                "PHB": Items(items: [Item(name: "Dagger", source: "PHB")]),
            ])
        }
    }

    @Test
    func `Adding parents of a bestiary keeps creatures and fluff apart`() {
        let goblin = Creature(name: "Goblin", source: "MM", passivePerception: .passive(9))
        let orc = Creature(name: "Orc", source: "MM", passivePerception: .passive(10))
        let fluff = Fluff<Creature>(name: "Goblin", source: "MM")

        var configuration = Bestiary.emptyConfiguration(editions: [:])
        Bestiary([goblin, orc], fluff: [fluff]).addParents(to: &configuration)
        #expect(configuration.creatures.parents == [goblin.uid: goblin, orc.uid: orc])
        #expect(configuration.fluff.parents == [fluff.identifier: fluff])
    }

    @Test
    func `Adding parents of backgrounds keeps them and fluff apart`() {
        let background = Background(name: "Acolyte", source: "PHB")
        let fluff = Fluff<Background>(name: "Acolyte", source: "PHB")

        var configuration = Backgrounds.emptyConfiguration(editions: [:])
        Backgrounds([background], fluff: [fluff]).addParents(to: &configuration)
        #expect(configuration.backgrounds.parents == [background.uid: background])
        #expect(configuration.fluff.parents == [fluff.identifier: fluff])
    }

    @Test
    func `Adding parents of facilities keeps them and fluff apart`() {
        let facility = BastionFacility(name: "Bedroom", source: "XDMG", type: .basic, entries: [])
        let fluff = Fluff<BastionFacility>(name: facility.name, source: facility.source)

        var configuration = BastionFacilities.emptyConfiguration(editions: [:])
        BastionFacilities(facilities: [facility], fluff: [fluff]).addParents(to: &configuration)
        #expect(configuration.facilities.parents == [facility.uid: facility])
        #expect(configuration.fluff.parents == [fluff.identifier: fluff])
    }

    @Test
    func `Adding parents of cults and boons keeps them apart`() {
        let cult = Cult(name: "Orcus", source: "MTF", entries: [])
        let boon = Boon(name: "Orcus", source: "MTF", type: .demonic, entries: [])

        var configuration = CultsAndBoons.emptyConfiguration(editions: [:])
        CultsAndBoons(cults: [cult], boons: [boon]).addParents(to: &configuration)
        #expect(configuration.cults.parents == [cult.uid: cult])
        #expect(configuration.boons.parents == [boon.uid: boon])
    }

    @Test
    func `Adding parents of decks and cards keeps them apart`() {
        let deck = Deck(name: "Sun", source: "HB", cards: ["Sun|Sun|HB"])
        let card = Card(name: "Sun", source: "HB", set: "Sun")
        let tarot = Card(name: "Sun", source: "HB", set: "Tarot Deck")

        var configuration = Decks.emptyConfiguration(editions: [:])
        Decks(decks: [deck], cards: [card, tarot]).addParents(to: &configuration)
        #expect(configuration.decks.parents == [deck.uid: deck])
        #expect(configuration.cards.parents == [card.identifier: card, tarot.identifier: tarot])
    }

    @Test
    func `Adding parents of feats keeps them and fluff apart`() {
        let feat = Feat(name: "Alert", source: "PHB")
        let fluff = Fluff<Feat>(name: "Alert", source: "PHB")

        var configuration = Feats.emptyConfiguration(editions: [:])
        Feats([feat], fluff: [fluff]).addParents(to: &configuration)
        #expect(configuration.feats.parents == [feat.uid: feat])
        #expect(configuration.fluff.parents == [fluff.identifier: fluff])
    }

    @Test
    func `Adding parents of items keeps items and groups apart`() {
        let item = Item(name: "Dagger", source: "PHB")
        let group = Item(name: "Daggers", source: "DMG")

        var configuration = Items.emptyConfiguration(editions: [:])
        Items(items: [item], groups: [group]).addParents(to: &configuration)
        #expect(configuration.items.parents == [item.uid: item])
        #expect(configuration.groups.parents == [group.uid: group])
    }

    @Test
    func `Adding parents of recipes keeps them and fluff apart`() {
        let recipe = Recipe(name: "Iron Rations", source: "HF", ingredients: [], instructions: [])
        let fluff = Fluff<Recipe>(name: recipe.name, source: recipe.source)

        var configuration = Recipes.emptyConfiguration(editions: [:])
        Recipes(recipes: [recipe], fluff: [fluff]).addParents(to: &configuration)
        #expect(configuration.recipes.parents == [recipe.uid: recipe])
        #expect(configuration.fluff.parents == [fluff.identifier: fluff])
    }

    @Test
    func `Adding parents of rewards keeps them and fluff apart`() {
        let reward = Reward(name: "Charm of Heroism", source: "DMG", type: .charm, entries: [])
        let fluff = Fluff<Reward>(name: reward.name, source: reward.source)

        var configuration = Rewards.emptyConfiguration(editions: [:])
        Rewards(rewards: [reward], fluff: [fluff]).addParents(to: &configuration)
        #expect(configuration.rewards.parents == [reward.uid: reward])
        #expect(configuration.fluff.parents == [fluff.identifier: fluff])
    }

    @Test
    func `Adding parents of a taxonomy keeps species and subspecies apart`() {
        let species = Species(name: "Elf", source: "PHB")
        let subspecies = Subspecies(name: "High", species: "Elf|PHB", source: "PHB")

        var configuration = Taxonomy.emptyConfiguration(editions: [:])
        Taxonomy(species: [species], subspecies: [subspecies]).addParents(to: &configuration)
        #expect(configuration.species.parents == [species.uid: species])
        #expect(configuration.subspecies.parents == [subspecies.identifier: subspecies])
    }

    @Test
    func `Adding stored content adds it to the parents of its kind`() {
        let group = Item(name: "Daggers", source: "DMG")

        var configuration = Items.emptyConfiguration(editions: [:])
        Items.addParents([group], of: .itemGroup, to: &configuration)
        #expect(configuration.items.parents.isEmpty)
        #expect(configuration.groups.parents == [group.uid: group])
    }

    @Test
    func `Adding stored content of a kind that the container doesn't hold is ignored`() {
        let baseItem = Item(name: "Dagger", source: "PHB")
        let goblin = Creature(name: "Goblin", source: "MM", passivePerception: .passive(9))

        var configuration = Items.emptyConfiguration(editions: [:])
        Items.addParents([baseItem], of: .baseItem, to: &configuration)
        Items.addParents([goblin], of: .creature, to: &configuration)
        #expect(configuration == Items.emptyConfiguration(editions: [:]))
    }

    @Test
    func `Adding stored content of another type is ignored`() {
        let cult = Cult(name: "Orcus", source: "MTF", entries: [])

        var configuration = Bestiary.emptyConfiguration(editions: [:])
        Bestiary.addParents([cult], of: .creature, to: &configuration)
        #expect(configuration.creatures.parents.isEmpty)
    }
}

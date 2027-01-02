//
//  ContentContainerTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Testing
@testable import FifthEdition

struct ContentContainerTests {
    /// Containers that are found at a fixed place in the data, which is every one but ``Homebrew``.
    static let fixedContainers: [any ContentContainer.Type] = [
        Adventures.self,
        Bestiary.self,
        Books.self,
        LegendaryGroups.self,
    ] + DataTests.publishedContainers + DataTests.copyableContainers

    /// Returns the names of the content in each collection of a container, by kind.
    static func names<Container: ContentContainer>(in container: Container) -> [Entity: [String]] {
        Container.collections.reduce(into: [:]) { names, collection in
            names[collection.entity] = collection.content(of: container).map(\.name)
        }
    }

    @Test
    func `Collections of languages include their scripts`() {
        let languages = Languages(
            [.init(name: "Dwarvish", source: "XPHB", script: Script("Dwarvish"))],
            scripts: [.init(name: "Dwarvish", source: "PHB", fonts: [])],
        )
        #expect(Self.names(in: languages) == [.language: ["Dwarvish"], .languageFluff: [], .script: ["Dwarvish"]])
    }

    @Test
    func `Collections of items tell groups from items`() {
        let items = Items(
            items: [Item(name: "Bag of Holding", source: "XDMG")],
            groups: [Item(name: "Spell Scroll", source: "XDMG")],
        )
        #expect(Self.names(in: items) == [
            .item: ["Bag of Holding"],
            .itemFluff: [],
            .itemGroup: ["Spell Scroll"],
        ])
    }

    @Test
    func `Collections of mundane items include the text for them`() {
        let baseItems = BaseItems(
            items: [Item(name: "Longsword", source: "XPHB")],
            typeAdditions: [.init(name: "Gaming Set", source: "XGE", appliesTo: Sourced(.gamingSet))],
            entries: [.init(name: "Ring of Resistance", source: "DMG")],
        )
        #expect(Self.names(in: baseItems) == [
            .baseItem: ["Longsword"],
            .itemEntry: ["Ring of Resistance"],
            .itemMastery: [],
            .itemProperty: [],
            .itemType: [],
            .itemTypeAdditionalEntries: ["Gaming Set"],
        ])
    }

    @Test
    func `Location of a container with a file for each source is its index`() {
        #expect(Bestiary.location == .indexed(indexPath: "data/bestiary/index.json", basePath: "data/bestiary"))
    }

    @Test
    func `Location of fluff with a file for each source is an index of its own`() {
        #expect(Bestiary.collections.map(\.location) == [
            .indexed(indexPath: "data/bestiary/index.json", basePath: "data/bestiary"),
            .indexed(indexPath: "data/bestiary/fluff-index.json", basePath: "data/bestiary"),
        ])
    }

    @Test
    func `Location of a container with one file is its path`() {
        #expect(Items.location == .shared(path: "data/items.json"))
    }

    @Test
    func `Homebrew has no fixed location`() {
        #expect(Homebrew.collections.allSatisfy { $0.location == nil })
    }

    @Test(arguments: fixedContainers)
    func `Every collection of a container other than homebrew has a location`(container: any ContentContainer.Type) {
        func check<Container: ContentContainer>(_: Container.Type) {
            for collection in Container.collections {
                #expect(collection.location != nil, "\(Container.self) \(collection.entity)")
            }
        }
        check(container)
    }
}

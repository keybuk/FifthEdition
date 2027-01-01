//
//  ContentCollectionTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ContentCollectionTests {
    @Test
    func `entity is that of the type by default`() {
        let collection = ContentCollection(\Items.items)
        #expect(collection.entity == .item)
    }

    @Test
    func `entity can differ from that of the type`() {
        let collection = ContentCollection(\Items.groups, entity: .itemGroup)
        #expect(collection.entity == .itemGroup)
    }

    @Test
    func `type is that of the content`() {
        let collection = ContentCollection(\Taxonomy.subspecies)
        #expect(collection.type is Subspecies.Type)
    }

    @Test
    func `keyPath is that of the property`() {
        let collection = ContentCollection(\Items.groups, entity: .itemGroup)
        #expect(collection.keyPath == \Items.groups)
    }

    @Test
    func `content is that of the property, in order`() {
        let conditions = ConditionsAndDiseases(
            conditions: [
                Condition.Rules(name: "Prone", source: "XPHB", entries: []),
                Condition.Rules(name: "Blinded", source: "XPHB", entries: []),
            ],
            diseases: [],
            statuses: [Status.Rules(name: "Surprised", source: "PHB", entries: [])],
        )
        let content = ContentCollection(\ConditionsAndDiseases.conditions).content(of: conditions)
        #expect(content.map(\.name) == ["Prone", "Blinded"])
        #expect(content.allSatisfy { $0 is Condition.Rules })
    }

    @Test
    func `content can be encoded, and decoded by the type of the collection`() throws {
        let conditions = ConditionsAndDiseases(
            conditions: [Condition.Rules(name: "Prone", source: "XPHB", entries: [])],
            diseases: [],
            statuses: [],
        )
        let collection = ContentCollection(\ConditionsAndDiseases.conditions)
        let content = try #require(collection.content(of: conditions).first)
        let data = try JSONEncoder().encode(content)

        let decoded: any CodableContent = try JSONDecoder().decode(collection.type, from: data)
        #expect(decoded as? Condition.Rules == conditions.conditions.first)
    }

    @Test
    func `location is that of the container by default`() {
        #expect(ContentCollection(\Items.items).location == Items.location)
    }

    @Test
    func `location can differ from that of the container`() {
        let location = ContentLocation.shared(path: "data/magicvariants.json")
        #expect(ContentCollection(\Items.items, location: location).location == location)
    }

    @Test
    func `Collections are equal when their property, entity and location are`() {
        let collection = ContentCollection(\Items.groups, entity: .itemGroup)
        #expect(collection == ContentCollection(\Items.groups, entity: .itemGroup))
        #expect(collection != ContentCollection(\Items.groups))
        #expect(collection != ContentCollection(\Items.items, entity: .itemGroup))
        #expect(collection != ContentCollection(
            \Items.groups,
            entity: .itemGroup,
            location: .shared(path: "data/magicvariants.json"),
        ))
    }

    @Test
    func `Equal collections have the same hash`() {
        let collections: Set = [
            ContentCollection(\Items.groups, entity: .itemGroup),
            ContentCollection(\Items.groups, entity: .itemGroup),
            ContentCollection(\Items.items),
        ]
        #expect(collections.count == 2)
    }
}

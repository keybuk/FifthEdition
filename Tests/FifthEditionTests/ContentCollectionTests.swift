//
//  ContentCollectionTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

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
    func `Collections are equal when their property and entity are`() {
        let collection = ContentCollection(\Items.groups, entity: .itemGroup)
        #expect(collection == ContentCollection(\Items.groups, entity: .itemGroup))
        #expect(collection != ContentCollection(\Items.groups))
        #expect(collection != ContentCollection(\Items.items, entity: .itemGroup))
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

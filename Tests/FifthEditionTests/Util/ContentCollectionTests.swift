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
        let collection = ContentCollection(\Items.item)
        #expect(collection.entity == .item)
    }

    @Test
    func `entity can differ from that of the type`() {
        let collection = ContentCollection(\Items.group, entity: .itemGroup)
        #expect(collection.entity == .itemGroup)
    }

    @Test
    func `type is that of the content`() {
        let collection = ContentCollection(\Taxonomy.subspecies)
        #expect(collection.type is Subspecies.Type)
    }

    @Test
    func `keyPath is that of the property`() {
        let collection = ContentCollection(\Items.group, entity: .itemGroup)
        #expect(collection.keyPath == \Items.group)
    }

    @Test
    func `content is that of the property, in order`() {
        let conditions = ConditionsAndDiseases(
            condition: [
                Condition.Rules(name: "Prone", source: "XPHB", entries: []),
                Condition.Rules(name: "Blinded", source: "XPHB", entries: []),
            ],
            disease: [],
            status: [Status.Rules(name: "Surprised", source: "PHB", entries: [])],
        )
        let content = ContentCollection(\ConditionsAndDiseases.condition).content(of: conditions)
        #expect(content.map(\.name) == ["Prone", "Blinded"])
        #expect(content.allSatisfy { $0 is Condition.Rules })
    }

    @Test
    func `Collections are equal when their property and entity are`() {
        let collection = ContentCollection(\Items.group, entity: .itemGroup)
        #expect(collection == ContentCollection(\Items.group, entity: .itemGroup))
        #expect(collection != ContentCollection(\Items.group))
        #expect(collection != ContentCollection(\Items.item, entity: .itemGroup))
    }

    @Test
    func `Equal collections have the same hash`() {
        let collections: Set = [
            ContentCollection(\Items.group, entity: .itemGroup),
            ContentCollection(\Items.group, entity: .itemGroup),
            ContentCollection(\Items.item),
        ]
        #expect(collections.count == 2)
    }
}

//
//  SavingThrowsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/14/26.
//

@testable import FifthEdition
import Foundation
import Testing

struct CreatureSavingThrowsCodableTests {
    @Test
    func `SavingThrows encodes as object`() throws {
        try testCodable(
            json: """
            {
                "str": "+2",
                "dex": "+4"
            }
            """,
            value: Creature.SavingThrows([
                .strength: .modifier(2),
                .dexterity: .modifier(4),
            ]),
        )
    }

    @Test
    func `SavingThrows encodes special`() throws {
        try testCodable(
            json: """
            {
                "str": "+2",
                "dex": "+4",
                "special": "advantage against humanoids",
            }
            """,
            value: Creature.SavingThrows([
                .strength: .modifier(2),
                .dexterity: .modifier(4),
            ],
            special: "advantage against humanoids"),
        )
    }
}

struct CreatureSavingThrowsCollectionTests {
    @Test
    func `subscript(_:)`() {
        let savingThrows: Creature.SavingThrows = [
            .strength: .modifier(2),
            .dexterity: .modifier(4),
        ]
        #expect(savingThrows[.strength] == .modifier(2))
        #expect(savingThrows[.dexterity] == .modifier(4))
        #expect(savingThrows[.wisdom] == nil)
    }

    @Test
    func `isEmpty returns true for empty saving throws`() {
        let savingThrows = Creature.SavingThrows([:])
        #expect(savingThrows.isEmpty == true)
    }

    @Test
    func `isEmpty returns false if saving throws`() {
        let savingThrows = Creature.SavingThrows([
            .strength: .modifier(2),
            .dexterity: .modifier(4),
        ])
        #expect(savingThrows.isEmpty == false)
    }

    @Test
    func `isEmpty returns false if special`() {
        let savingThrows = Creature.SavingThrows([:],
                                                 special: "advantage against humanoids")
        #expect(savingThrows.isEmpty == false)
    }
}

struct CreatureSavingThrowsInitTests {
    @Test
    func `init(_:) sets savingThrows`() {
        let savingThrows = Creature.SavingThrows([
            .strength: .modifier(2),
            .dexterity: .modifier(4),
        ])
        #expect(savingThrows.savingThrows == [
            .strength: .modifier(2),
            .dexterity: .modifier(4),
        ])
    }

    @Test
    func `init(_:special:) sets savingThrows and special`() {
        let savingThrows = Creature.SavingThrows([.strength: .modifier(2)],
                                                 special: "advantage against humanoids")
        #expect(savingThrows.savingThrows == [.strength: .modifier(2)])
        #expect(savingThrows.special == "advantage against humanoids")
    }

    @Test
    func `init(dictionaryLiteral:) sets savingThrows`() {
        let savingThrows: Creature.SavingThrows = [
            .strength: .modifier(2),
            .dexterity: .modifier(4),
        ]
        #expect(savingThrows.savingThrows == [
            .strength: .modifier(2),
            .dexterity: .modifier(4),
        ])
    }
}

//
//  Vehicle+Ship+Component+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import Testing
@testable import FifthEdition

struct VehicleShipComponentChangeableTests {
    /// Sails with a fish everywhere that text can be.
    static let sails = Vehicle.Ship.Component(
        name: "Fish Sails",
        hitPoints: .init(100, note: "one fish per 25 damage"),
        locomotion: [.init(mode: "fish", entries: ["Follows the fish."])],
        speeds: [.init(mode: "fish", entries: ["20 fish"])],
        entries: ["Made of fish."],
    )

    /// Replacement of each fish.
    static let replacement = Replacement("fish", replacement: "cod")

    @Test
    func `Text change reaches only the entries by default`() throws {
        var expected = Self.sails
        expected.entries = ["Made of cod."]
        #expect(try Self.sails.applying(.replace(Self.replacement)) == expected)
    }

    @Test
    func `Text change reaches the properties it names`() throws {
        var expected = Self.sails
        expected.hitPoints?.note = "one cod per 25 damage"
        #expect(try Self.sails.applying(.replace(Self.replacement, in: [.hitPointsNote])) == expected)

        expected = Self.sails
        expected.locomotion = [.init(mode: "fish", entries: ["Follows the cod."])]
        #expect(try Self.sails.applying(.replace(Self.replacement, in: [.locomotion])) == expected)

        expected = Self.sails
        expected.speeds = [.init(mode: "fish", entries: ["20 cod"])]
        #expect(try Self.sails.applying(.replace(Self.replacement, in: [.speeds])) == expected)

        expected = Self.sails
        expected.name = "Cod Sails"
        let replacement = Replacement("Fish", replacement: "Cod")
        #expect(try Self.sails.applying(.replace(replacement, in: [.name])) == expected)
    }

    @Test
    func `Text change leaves hit points without a note alone`() throws {
        let helm = Vehicle.Ship.Component(name: "Helm", hitPoints: .init(50))
        #expect(try helm.applying(.replace(Self.replacement, in: [.hitPointsNote])) == helm)
    }
}

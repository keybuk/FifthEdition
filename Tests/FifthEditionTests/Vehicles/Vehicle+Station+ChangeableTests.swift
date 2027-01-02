//
//  Vehicle+Station+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import Testing
@testable import FifthEdition

struct VehicleStationChangeableTests {
    /// Weapon that throws fish.
    static let launcher = Vehicle.Station(
        name: "fish launcher",
        entries: ["Throws a fish."],
        actions: [.init("Load the fish", entries: ["Load a fish."])],
    )

    /// Replacement of each fish.
    static let replacement = Replacement("fish", replacement: "cod")

    @Test
    func `Text change reaches the entries and actions by default`() throws {
        var expected = Self.launcher
        expected.entries = ["Throws a cod."]
        expected.actions = [.init("Load the cod", entries: ["Load a cod."])]
        #expect(try Self.launcher.applying(.replace(Self.replacement)) == expected)
    }

    @Test
    func `Text change reaches the name when it says so`() throws {
        var expected = Self.launcher
        expected.name = "cod launcher"
        #expect(try Self.launcher.applying(.replace(Self.replacement, in: [.name])) == expected)
    }
}

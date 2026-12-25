//
//  Vehicle+Ship+Component+PrintedEntriesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct VehicleShipComponentPrintedEntriesTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `Movement comes before the description`() {
        let component = Vehicle.Ship.Component(
            name: "Sails",
            locomotion: [.init(mode: "water", entries: ["The wind."])],
            speeds: [.init(mode: "water", entries: ["45 ft."])],
            entries: ["Made of canvas."],
        )
        #expect(component.printedEntries(locale: Self.locale) == [
            .list(.init(items: [
                .item(.init(name: "Locomotion (water)", entries: ["The wind."])),
                .item(.init(name: "Speed (water)", entries: ["45 ft."])),
            ], style: .hangNoTitle)),
            "Made of canvas.",
        ])
    }

    @Test
    func `Component that doesn't move the ship has only its description`() {
        let component = Vehicle.Ship.Component(name: "Helm", entries: ["Turn."])
        #expect(component.printedEntries(locale: Self.locale) == ["Turn."])
    }
}

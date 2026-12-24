//
//  ShipComponent+PrintedEntriesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ShipComponentPrintedEntriesTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `Movement comes before the description`() {
        let component = ShipComponent(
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
        let component = ShipComponent(name: "Helm", entries: ["Turn."])
        #expect(component.printedEntries(locale: Self.locale) == ["Turn."])
    }
}

//
//  Entry+Bonus+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct EntryBonusFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: [
        (2, "+2"),
        (0, "+0"),
        (-1, "-1"),
        (1000, "+1,000"),
    ])
    func `bonus formats a signed number`(value: Int, expected: String) {
        let formatter = Entry.Bonus.FormatStyle.bonus.locale(Self.locale)
        let formatted = formatter.format(.init(value: value))
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(.init(value: value))
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.bonus == Entry.Bonus(value: value))
    }

    @Test(arguments: [
        (10, "+10 ft."),
        (0, "—"),
        (-10, "-10 ft."),
        (1000, "+1,000 ft."),
    ])
    func `bonusSpeed formats a signed number of feet`(value: Int, expected: String) {
        let formatter = Entry.Bonus.FormatStyle.bonusSpeed.locale(Self.locale)
        let formatted = formatter.format(.init(value: value))
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(.init(value: value))
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.bonus == Entry.Bonus(value: value))
    }

    @Test
    func `number is formatted in the locale`() {
        let locale = Locale(identifier: "de_DE")
        #expect(Entry.Bonus(value: 1000).formatted(.bonus.locale(locale)) == "+1.000")
        #expect(Entry.Bonus(value: 1000).formatted(.bonusSpeed.locale(locale)) == "+1.000 ft.")
    }
}

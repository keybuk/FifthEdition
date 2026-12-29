//
//  ToolProficienciesFormatStyleTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ToolProficienciesFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: [
        (.conjoined, "thieves' tools, tinker's tools, and one type of artisan's tools"),
        (.sentence, "Thieves' tools, tinker's tools, one type of artisan's tools"),
    ] as [(ToolProficienciesFormatStyle.List, String)])
    func `toolProficiencies() formats list`(list: ToolProficienciesFormatStyle.List, expected: String) {
        let tools = ["{@item thieves' tools|phb}", "{@item tinker's tools|phb}", "one type of artisan's tools"]
        let formatter: ToolProficienciesFormatStyle = .toolProficiencies(list: list).locale(Self.locale)
        let formatted = formatter.format(tools)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(tools)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.runs.compactMap(\.reference) == [
            .content(.item, name: "thieves' tools", source: "phb"),
            .content(.item, name: "tinker's tools", source: "phb"),
        ])
    }

    @Test
    func `toolProficiencies() formats one tool`() {
        let formatter: ToolProficienciesFormatStyle = .toolProficiencies(list: .sentence).locale(Self.locale)
        #expect(formatter.format(["three musical instruments of your choice"])
            == "Three musical instruments of your choice")
    }
}

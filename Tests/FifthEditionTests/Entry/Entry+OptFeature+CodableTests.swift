//
//  Entry+OptFeature+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Testing
@testable import FifthEdition

struct EntryOptFeatureCodableTests {
    @Test
    func `Optional feature entry`() throws {
        try testCodable(
            json: """
            {
                "type": "optfeature",
                "name": "Agonizing Blast",
                "prerequisite": "{@spell eldritch blast} cantrip",
                "entries": ["Add your Charisma modifier."]
            }
            """,
            value: Entry.optFeature(.init(
                name: "Agonizing Blast",
                prerequisite: "{@spell eldritch blast} cantrip",
                entries: ["Add your Charisma modifier."],
            )),
        )
    }
}

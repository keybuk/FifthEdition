//
//  Entry+FlowBlock+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Testing
@testable import FifthEdition

struct EntryFlowBlockCodableTests {
    @Test
    func `Flow block without entries`() throws {
        try testCodable(
            json: """
            {
                "type": "flowBlock",
                "name": "Start"
            }
            """,
            value: Entry.flowBlock(.init(name: "Start")),
        )
    }
}

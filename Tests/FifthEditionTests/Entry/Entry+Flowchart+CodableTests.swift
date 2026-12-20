//
//  Entry+Flowchart+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Testing
@testable import FifthEdition

struct EntryFlowchartCodableTests {
    @Test
    func `Flowchart entry`() throws {
        try testCodable(
            json: """
            {
                "type": "flowchart",
                "blocks": [
                    {
                        "type": "flowBlock",
                        "name": "Step 1",
                        "entries": ["Begin."]
                    }
                ]
            }
            """,
            value: Entry.flowchart(.init(blocks: [.flowBlock(.init(name: "Step 1", entries: ["Begin."]))])),
        )
    }
}

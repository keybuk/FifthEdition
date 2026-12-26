//
//  ActionsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import Testing
@testable import FifthEdition

struct ActionsCodableTests {
    @Test
    func `Actions with rules`() throws {
        try testCodable(
            json: """
            {
                "action": [
                    {
                        "name": "Dash",
                        "source": "PHB",
                        "page": 192,
                        "entries": [
                            "You gain extra movement for the current turn."
                        ]
                    }
                ]
            }
            """,
            value: Actions(
                [
                    Action.Rules(
                        name: "Dash",
                        source: "PHB",
                        page: 192,
                        entries: ["You gain extra movement for the current turn."],
                    ),
                ],
            ),
        )
    }

    @Test
    func `Actions with meta block`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "dependencies": {
                        "action": [
                            "PHB"
                        ]
                    }
                },
                "action": [
                    {
                        "name": "Dash",
                        "source": "PHB",
                        "entries": [
                            "You gain extra movement for the current turn."
                        ]
                    }
                ]
            }
            """,
            value: Actions(
                [
                    Action.Rules(
                        name: "Dash",
                        source: "PHB",
                        entries: ["You gain extra movement for the current turn."],
                    ),
                ],
                meta: Meta(
                    dependencies: [.action: ["PHB"]],
                ),
            ),
        )
    }

    @Test
    func `Actions from array literal`() {
        let rules = Action.Rules(
            name: "Dash",
            source: "PHB",
            entries: ["You gain extra movement for the current turn."],
        )
        let actions: Actions = [rules]
        #expect(actions.actions == [rules])
        #expect(actions.meta == nil)
    }
}

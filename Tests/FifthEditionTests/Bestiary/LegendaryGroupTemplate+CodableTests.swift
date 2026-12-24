//
//  LegendaryGroupTemplate+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct LegendaryGroupTemplateCodableTests {
    @Test
    func `Template with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Shadow Dragon",
                "source": "FTD",
                "page": 142,
                "ref": "{@legroup Shadow Dragon|FTD}",
                "apply": {
                    "_mod": {
                        "lairActions": [
                            {
                                "mode": "appendArr",
                                "items": [
                                    "Lights go out."
                                ]
                            }
                        ]
                    }
                }
            }
            """,
            value: LegendaryGroupTemplate(
                "Shadow Dragon",
                source: "FTD",
                page: 142,
                origin: "{@legroup Shadow Dragon|FTD}",
                changes: .init(lairActions: [.append(["Lights go out."])]),
            ),
        )
    }
}

//
//  LegendaryGroupsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct LegendaryGroupsCodableTests {
    @Test
    func `Legendary groups with legendary groups`() throws {
        try testCodable(
            json: """
            {
                "legendaryGroup": [
                    {
                        "name": "Lich",
                        "source": "MM"
                    }
                ]
            }
            """,
            value: [LegendaryGroup("Lich", source: "MM")] as LegendaryGroups,
        )
    }
}

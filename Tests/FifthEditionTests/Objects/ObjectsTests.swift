//
//  ObjectsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ObjectsCodableTests {
    @Test
    func `Objects with objects and fluff`() throws {
        try testCodable(
            json: """
            {
                "object": [
                    {
                        "name": "Barrel",
                        "source": "HB",
                        "size": [
                            "M"
                        ],
                        "objectType": "U",
                        "hp": 18
                    }
                ],
                "objectFluff": [
                    {
                        "name": "Barrel",
                        "source": "HB",
                        "entries": [
                            "Not a mimic. Probably."
                        ]
                    }
                ]
            }
            """,
            value: Objects(
                [Object(name: "Barrel", source: "HB", type: .unknown, size: [.medium], hitPoints: .fixed(18))],
                fluff: [Fluff(name: "Barrel", source: "HB", entries: ["Not a mimic. Probably."])],
            ),
        )
    }

    @Test
    func `Fluff can be a copy of other fluff in the file`() throws {
        let objects = try JSONDecoder().decode(Objects.self, from: Data("""
        {
            "objectFluff": [
                {"name": "Keg", "source": "HB", "_copy": {"name": "Barrel", "source": "HB"}},
                {"name": "Barrel", "source": "HB", "entries": ["Not a mimic. Probably."]}
            ]
        }
        """.utf8), configuration: Objects.emptyConfiguration(editions: [:]))
        #expect(objects.objects.isEmpty)
        #expect(objects.fluff.map(\.entries) == [["Not a mimic. Probably."], ["Not a mimic. Probably."]])
        #expect(objects.fluff.map(\.copyOf) == ["Barrel|HB", nil])
    }

    @Test
    func `Fluff that is a copy of fluff not in the file throws`() {
        #expect(throws: UnresolvedCopiesError([.objectFluff: ["Barrel|HB"]])) {
            try JSONDecoder().decode(Objects.self, from: Data("""
            {
                "objectFluff": [
                    {"name": "Keg", "source": "HB", "_copy": {"name": "Barrel", "source": "HB"}}
                ]
            }
            """.utf8), configuration: Objects.emptyConfiguration(editions: [:]))
        }
    }
}

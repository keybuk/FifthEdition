//
//  Index+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/7/26.
//

import Testing
@testable import FifthEdition

struct IndexCodableTests {
    @Test
    func `Index with list`() throws {
        try testCodable(
            json: """
            {
              "XDMG" : "foo-xdmg.json",
              "XMM" : "foo-xmm.json",
              "XPHB" : "foo-xphb.json"
            }
            """,
            value: Index([
                "XDMG": "foo-xdmg.json",
                "XMM": "foo-xmm.json",
                "XPHB": "foo-xphb.json",
            ]),
        )
    }

    @Test
    func `Index from dictionary literal`() {
        let index: Index = [
            "XMM": "foo-xmm.json",
            "XPHB": "foo-xphb.json",
        ]
        #expect(index.entries == ["XMM": "foo-xmm.json", "XPHB": "foo-xphb.json"])
    }
}

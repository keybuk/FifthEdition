//
//  KeyedDecodingContainer+EditionsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/31/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct KeyedDecodingContainerEditionsTests {
    @Test
    func `Contents have the edition of their source`() throws {
        let json = #"""
        {
            "sense": [
                {"name": "Blindsight", "source": "PHB", "entries": []},
                {"name": "Blindsight", "source": "XPHB", "entries": []},
                {"name": "Blindsight", "source": "HB", "entries": []}
            ]
        }
        """#
        let editions: SourceEditions = ["PHB": .legacy, "XPHB": .modern]
        let senses = try JSONDecoder().decode(Senses.self, from: Data(json.utf8), configuration: editions)
        #expect(senses.senses.map(\._edition) == [.legacy, .modern, nil])
    }

    @Test
    func `Missing array throws unless it may be absent`() throws {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Senses.self, from: Data("{}".utf8), configuration: [:])
        }
        #expect(try JSONDecoder().decode(BaseItems.self, from: Data("{}".utf8), configuration: [:]).items == [])
    }
}

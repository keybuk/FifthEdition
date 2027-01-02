//
//  KeyedDecodingContainer+StatEntryTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import Foundation
import Testing
@testable import FifthEdition

struct KeyedDecodingContainerStatEntryTests {
    @Test(arguments: [
        #""Medium""#,
        #"{"type": "item", "name": "Size:", "entries": []}"#,
        #"{"type": "item", "name": "Size:", "entries": ["Medium", "Small"]}"#,
    ])
    func `Stat that isn't an item with one entry throws`(sizeEntry: String) {
        let json = #"{"name": "Elf", "source": "HB", "sizeEntry": \#(sizeEntry)}"#
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Species.self, from: Data(json.utf8))
        }
    }

    @Test
    func `Item with its entry by itself`() throws {
        let json = #"""
        {"name": "Elf", "source": "HB", "sizeEntry": {"type": "item", "name": "Size:", "entry": "Medium"}}
        """#
        let species = try JSONDecoder().decode(Species.self, from: Data(json.utf8))
        #expect(species.sizeEntry == "Medium")
    }
}

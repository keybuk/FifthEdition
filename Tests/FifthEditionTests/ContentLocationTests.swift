//
//  ContentLocationTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/31/26.
//

import Testing
@testable import FifthEdition

struct ContentLocationTests {
    @Test
    func `path of files listed in an index is that of the index`() {
        let location = ContentLocation.indexed(indexPath: "data/spells/index.json", basePath: "data/spells")
        #expect(location.path == "data/spells/index.json")
    }

    @Test
    func `path of a shared file is that of the file`() {
        #expect(ContentLocation.shared(path: "data/items.json").path == "data/items.json")
    }
}

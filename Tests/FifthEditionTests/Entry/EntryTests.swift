//
//  EntryTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/3/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct EntryStringInterpolationTests {
    @Test
    func `init(stringInterpolation:) sets string`() {
        let name = "goblin"
        let entry: Entry = "The \(name) makes {@dice \(2)d6} attacks."
        #expect(entry == .string("The goblin makes {@dice 2d6} attacks."))
    }
}

//
//  Entry+RefFeat+ReferenceTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Testing
@testable import FifthEdition

struct EntryRefFeatReferenceTests {
    @Test
    func `reference is to content of entry`() {
        let entry = Entry.RefFeat("Archery|XPHB")
        #expect(entry.displayName == "Archery")
        #expect(entry.reference == .content(.feat, name: "Archery", source: "XPHB"))
    }

    @Test
    func `displayName is name of reference`() {
        #expect(Entry.RefFeat("Archery|XPHB", name: "Bows").displayName == "Bows")
    }
}

//
//  Entry+RefOptionalFeature+ReferenceTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Testing
@testable import FifthEdition

struct EntryRefOptionalFeatureReferenceTests {
    @Test
    func `reference is to content of entry`() {
        let entry = Entry.RefOptionalFeature("Archery|XPHB")
        #expect(entry.displayName == "Archery")
        #expect(entry.reference == .content(.optionalFeature, name: "Archery", source: "XPHB"))
    }

    @Test
    func `displayName is name of reference`() {
        #expect(Entry.RefOptionalFeature("Archery|XPHB", name: "Bows").displayName == "Bows")
    }
}

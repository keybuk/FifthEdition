//
//  DiseaseTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/15/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct DiseaseRawRepresentableTests {
    @Test
    func `init(rawValue:) sets rawValue`() {
        #expect(Disease(rawValue: "Cackle Fever").rawValue == "Cackle Fever")
    }

    @Test
    func `init(_:) sets rawValue`() {
        #expect(Disease("Cackle Fever") == Disease(rawValue: "Cackle Fever"))
    }
}

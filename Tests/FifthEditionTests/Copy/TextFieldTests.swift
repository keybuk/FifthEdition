//
//  TextFieldTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct TextFieldTests {
    @Test
    func `defaults holds every field except name`() {
        #expect(TextField.defaults == Set(TextField.allCases).subtracting([.name]))
    }
}

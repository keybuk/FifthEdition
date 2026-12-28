//
//  DecodableContentTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct DecodableContentTests {
    static let book = Book(
        name: "Plane Shift: Zendikar",
        id: "PS-Z",
        source: "PSZ",
        group: .supplement,
        published: Date(timeIntervalSince1970: 0),
        contents: [],
    )

    @Test
    func `entity of the type is used through the protocol`() {
        let content: any DecodableContent = Condition.Rules(name: "Blinded", source: "XPHB", entries: [])
        #expect(type(of: content).entity == .condition)
    }

    @Test
    func `uid is made from the name and source`() {
        let content: any DecodableContent = Self.book
        #expect(content.uid == UID("Plane Shift: Zendikar", source: "PSZ"))
    }

    @Test
    func `Published content is told from books`() {
        let content: [any DecodableContent] = [
            Self.book,
            Condition.Rules(name: "Blinded", source: "XPHB", entries: []),
        ]
        #expect(content.map { $0 is any PublishedContent } == [false, true])
    }
}

//
//  Entry+Gallery+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Foundation
import Testing
@testable import FifthEdition

struct EntryGalleryCodableTests {
    @Test
    func `Gallery entry`() throws {
        try testCodable(
            json: """
            {
                "type": "gallery",
                "images": [
                    {
                        "type": "image",
                        "href": {
                            "type": "external",
                            "url": "https://example.com/a.webp"
                        }
                    },
                    {
                        "type": "image",
                        "href": {
                            "type": "internal",
                            "path": "b.webp"
                        },
                        "title": "B"
                    }
                ]
            }
            """,
            value: Entry.gallery(.init(images: [
                .init(href: .url(#require(URL(string: "https://example.com/a.webp")))),
                .init(href: .path("b.webp"), title: "B"),
            ])),
        )
    }
}

//
//  Entry+Image+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Foundation
import Testing
@testable import FifthEdition

struct EntryImageCodableTests {
    @Test
    func `Image entry`() throws {
        try testCodable(
            json: """
            {
                "type": "image",
                "href": {
                    "type": "internal",
                    "path": "adventure/LMoP/map.webp"
                },
                "hrefThumbnail": {
                    "type": "internal",
                    "path": "adventure/LMoP/thumbnail/map.webp"
                },
                "title": "Cragmaw Hideout",
                "credit": "Mike Schley",
                "altText": "A map of a cave.",
                "imageType": "map",
                "grid": {
                    "type": "square",
                    "size": 60,
                    "offsetX": 5,
                    "offsetY": -5,
                    "scale": 1.5,
                    "units": "feet",
                    "distance": 5
                },
                "mapRegions": [
                    {
                        "area": "001",
                        "points": [[0, 0], [10, 0], [10, 10]]
                    }
                ],
                "labelMapRegions": true,
                "mapParent": {
                    "id": "002",
                    "offsetX": 100,
                    "offsetY": 200,
                    "scaleX": 0.5,
                    "scaleY": 0.5,
                    "autoScale": false
                },
                "mapName": "Hideout",
                "width": 1200,
                "height": 800,
                "maxWidth": 600,
                "maxHeight": 400,
                "maxWidthUnits": "px",
                "maxHeightUnits": "px",
                "style": "deity-symbol",
                "expectsLightBackground": true,
                "expectsDarkBackground": true,
                "id": "003"
            }
            """,
            value: Entry.image(.init(
                id: "003",
                href: .path("adventure/LMoP/map.webp"),
                hrefThumbnail: .path("adventure/LMoP/thumbnail/map.webp"),
                title: "Cragmaw Hideout",
                credit: "Mike Schley",
                altText: "A map of a cave.",
                imageType: .map,
                grid: .init(
                    type: .square,
                    size: 60,
                    offsetX: 5,
                    offsetY: -5,
                    scale: 1.5,
                    units: "feet",
                    distance: 5,
                ),
                mapRegions: [.init(area: "001", points: [[0, 0], [10, 0], [10, 10]])],
                labelMapRegions: true,
                mapParent: .init(id: "002", offsetX: 100, offsetY: 200, scaleX: 0.5, scaleY: 0.5, autoScale: false),
                mapName: "Hideout",
                width: 1200,
                height: 800,
                maxWidth: 600,
                maxHeight: 400,
                maxWidthUnits: .pixels,
                maxHeightUnits: .pixels,
                style: .deitySymbol,
                expectsLightBackground: true,
                expectsDarkBackground: true,
            )),
        )
    }

    @Test
    func `Unknown style throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Entry.self, from: Data("""
            {
                "type": "image",
                "href": {
                    "type": "internal",
                    "path": "adventure/LMoP/map.webp"
                },
                "style": "sideways"
            }
            """.utf8))
        }
    }
}

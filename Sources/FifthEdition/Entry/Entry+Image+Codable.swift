//
//  Entry+Image+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

extension Entry.Image: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        href = try container.decode(MediaHref.self, forKey: .href)
        hrefThumbnail = try container.decodeIfPresent(MediaHref.self, forKey: .hrefThumbnail)
        title = try container.decodeIfPresent(String.self, forKey: .title)
        credit = try container.decodeIfPresent(String.self, forKey: .credit)
        altText = try container.decodeIfPresent(String.self, forKey: .altText)
        imageType = try container.decodeIfPresent(ImageType.self, forKey: .imageType)
        grid = try container.decodeIfPresent(Grid.self, forKey: .grid)
        mapRegions = try container.decodeIfPresent([MapRegion].self, forKey: .mapRegions) ?? []
        labelMapRegions = try container.decodeIfPresent(Bool.self, forKey: .labelMapRegions)
        mapParent = try container.decodeIfPresent(MapParent.self, forKey: .mapParent)
        mapName = try container.decodeIfPresent(String.self, forKey: .mapName)
        width = try container.decodeIfPresent(Int.self, forKey: .width)
        height = try container.decodeIfPresent(Int.self, forKey: .height)
        maxWidth = try container.decodeIfPresent(Int.self, forKey: .maxWidth)
        maxHeight = try container.decodeIfPresent(Int.self, forKey: .maxHeight)
        maxWidthUnits = try container.decodeIfPresent(String.self, forKey: .maxWidthUnits)
        maxHeightUnits = try container.decodeIfPresent(String.self, forKey: .maxHeightUnits)
        style = try container.decodeIfPresent(String.self, forKey: .style)
        expectsLightBackground = try container.decodeIfPresent(Bool.self, forKey: .expectsLightBackground)
        expectsDarkBackground = try container.decodeIfPresent(Bool.self, forKey: .expectsDarkBackground)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(href, forKey: .href)
        try container.encodeIfPresent(hrefThumbnail, forKey: .hrefThumbnail)
        try container.encodeIfPresent(title, forKey: .title)
        try container.encodeIfPresent(credit, forKey: .credit)
        try container.encodeIfPresent(altText, forKey: .altText)
        try container.encodeIfPresent(imageType, forKey: .imageType)
        try container.encodeIfPresent(grid, forKey: .grid)
        try container.encodeIfPresent(!mapRegions.isEmpty ? mapRegions : nil, forKey: .mapRegions)
        try container.encodeIfPresent(labelMapRegions, forKey: .labelMapRegions)
        try container.encodeIfPresent(mapParent, forKey: .mapParent)
        try container.encodeIfPresent(mapName, forKey: .mapName)
        try container.encodeIfPresent(width, forKey: .width)
        try container.encodeIfPresent(height, forKey: .height)
        try container.encodeIfPresent(maxWidth, forKey: .maxWidth)
        try container.encodeIfPresent(maxHeight, forKey: .maxHeight)
        try container.encodeIfPresent(maxWidthUnits, forKey: .maxWidthUnits)
        try container.encodeIfPresent(maxHeightUnits, forKey: .maxHeightUnits)
        try container.encodeIfPresent(style, forKey: .style)
        try container.encodeIfPresent(expectsLightBackground, forKey: .expectsLightBackground)
        try container.encodeIfPresent(expectsDarkBackground, forKey: .expectsDarkBackground)
        try encodeCommonProperties(to: &container)
    }
}

extension Entry.Image.MapRegion: Codable {
    enum CodingKeys: String, CodingKey {
        case area
        case points
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        area = try container.decodeIfPresent(String.self, forKey: .area)
        points = try container.decodeIfPresent([[Int]].self, forKey: .points) ?? []
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(area, forKey: .area)
        try container.encodeIfPresent(!points.isEmpty ? points : nil, forKey: .points)
    }
}

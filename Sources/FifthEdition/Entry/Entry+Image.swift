//
//  Entry+Image.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import MemberwiseInit
import RawRepresentableOptions

public extension Entry {
    /// Image.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Image: Equatable, Hashable, Sendable {
        /// Kind of image.
        public enum ImageType: String, Codable, Sendable {
            /// Map intended for the Dungeon Master.
            case map

            /// Map intended to be shown to players.
            case mapPlayer
        }

        /// Map grid.
        @MemberwiseInit(.public, optionalsDefaultNil: true)
        public struct Grid: Codable, Equatable, Hashable, Sendable {
            /// Kind of grid.
            public enum GridType: String, Codable, Sendable {
                /// Map has no grid.
                case gridless = "none"

                /// Grid of squares.
                case square

                /// Grid of hexagons in rows, with odd rows shifted.
                case hexRowsOdd

                /// Grid of hexagons in rows, with even rows shifted.
                case hexRowsEven

                /// Grid of hexagons in columns, with odd columns shifted.
                case hexColsOdd

                /// Grid of hexagons in columns, with even columns shifted.
                case hexColsEven
            }

            /// Kind of grid.
            public var type: GridType?

            /// Size of a single grid square or hex, in pixels.
            public var size: Int?

            /// Horizontal offset of the grid, in pixels.
            public var offsetX: Int?

            /// Vertical offset of the grid, in pixels.
            public var offsetY: Int?

            /// Map image scaling.
            public var scale: Double?

            /// Unit of measurement for the grid, such as `feet`.
            public var units: String?

            /// Number of units per grid square or hex.
            public var distance: Double?
        }

        /// Labelled region of a map.
        @MemberwiseInit(.public, optionalsDefaultNil: true)
        public struct MapRegion: Equatable, Hashable, Sendable {
            /// Identifier of the area entry for the region.
            public var area: String?

            /// Polygon points bounding the region.
            public var points: [[Int]] = []
        }

        /// Position of a map within a parent map.
        @MemberwiseInit(.public, optionalsDefaultNil: true)
        public struct MapParent: Codable, Equatable, Hashable, Sendable {
            /// Identifier of the parent map.
            public var id: String?

            /// Horizontal position within the parent map.
            public var offsetX: Int?

            /// Vertical position within the parent map.
            public var offsetY: Int?

            /// Horizontal scaling to match the parent map.
            public var scaleX: Double?

            /// Vertical scaling to match the parent map.
            public var scaleY: Double?

            /// Whether scaling is derived from the size ratio of the two maps.
            public var autoScale: Bool?
        }

        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Link to the image.
        public var href: MediaHref

        /// Link to a thumbnail of the image.
        public var hrefThumbnail: MediaHref?

        /// Title of the image, which may contain inline markup, see <doc:Markup>.
        public var title: String?

        /// Credit for the image, which may contain inline markup, see <doc:Markup>.
        public var credit: String?

        /// Alternative text for accessibility.
        ///
        /// May contain inline markup, see <doc:Markup>, which should be removed before use.
        public var altText: String?

        /// Kind of image.
        public var imageType: ImageType?

        /// Map grid.
        public var grid: Grid?

        /// Labelled regions of a map.
        public var mapRegions: [MapRegion] = []

        /// Whether map regions should be labelled.
        public var labelMapRegions: Bool?

        /// Position of the map within a parent map.
        public var mapParent: MapParent?

        /// Name of the map.
        public var mapName: String?

        /// Actual width of the image, in pixels.
        public var width: Int?

        /// Actual height of the image, in pixels.
        public var height: Int?

        /// Maximum display width.
        public var maxWidth: Int?

        /// Maximum display height.
        public var maxHeight: Int?

        /// Units of the maximum display width, which are pixels when `nil`.
        public var maxWidthUnits: Unit?

        /// Units of the maximum display height, which are pixels when `nil`.
        public var maxHeightUnits: Unit?

        /// Style of the image.
        public var style: Style?

        /// Whether the image is mostly transparent and expects a light background.
        public var expectsLightBackground: Bool?

        /// Whether the image is mostly transparent and expects a dark background.
        public var expectsDarkBackground: Bool?
    }
}

extension Entry.Image: Entry.Common {}

public extension Entry.Image {
    /// Style of an image.
    enum Style: String, Codable, Equatable, Hashable, Sendable {
        /// Speaker in a comic, to the left of what they say.
        case comicSpeakerLeft = "comic-speaker-left"

        /// Speaker in a comic, to the right of what they say.
        case comicSpeakerRight = "comic-speaker-right"

        /// Symbol of a deity, in a small size.
        case deitySymbol = "deity-symbol"
    }
}

public extension Entry.Image {
    /// Unit that the maximum display size of an image is given in.
    @RawRepresentableOptions
    struct Unit: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// Percentage of the space available.
        @Option("%") public static var percent: Self

        /// Pixels.
        @Option("px") public static var pixels: Self

        /// Percentage of the height of the visible part of the page.
        @Option("dvh") public static var viewportHeight: Self
    }
}

//
//  EntryImageSize.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import CoreGraphics
import FifthEdition

/// Size to display the picture of an image at.
///
/// A picture is displayed at its actual size, with each pixel as a point, unless that is larger than the space it has
/// or the maximum size of the image, when it is made smaller in proportion. The symbol of a deity is always given the
/// same small space, and the speaker of a comic is small enough to leave room for their speech.
struct EntryImageSize: Equatable, Sendable {
    /// Largest width of the speaker of a comic.
    private static let speakerWidth: CGFloat = 160

    /// Width and height of the space for the symbol of a deity.
    private static let symbolLength: CGFloat = 120

    /// Actual size of the picture, or `nil` when the image doesn't have one.
    private let actualSize: CGSize?

    /// Whether the picture is given all of the space it can have, whatever its actual size.
    private let isFixed: Bool

    /// Largest size to display the picture at, which is infinite in a direction without a limit.
    private let maximumSize: CGSize

    /// Creates the size of an image.
    /// - Parameter image: Image to display.
    init(_ image: Entry.Image) {
        let width = Self.length(image.width)
        let height = Self.length(image.height)
        actualSize = if let width, let height { CGSize(width: width, height: height) } else { nil }

        isFixed = image.style == .deitySymbol
        maximumSize = if isFixed {
            CGSize(width: Self.symbolLength, height: Self.symbolLength)
        } else if image.speakerEdge != nil {
            CGSize(width: min(width ?? .infinity, Self.speakerWidth), height: height ?? .infinity)
        } else {
            CGSize(
                width: min(width ?? .infinity, Self.length(image.maxWidth, units: image.maxWidthUnits) ?? .infinity),
                height: min(
                    height ?? .infinity,
                    Self.length(image.maxHeight, units: image.maxHeightUnits) ?? .infinity,
                ),
            )
        }
    }

    /// Returns the largest size that the picture can have.
    /// - Parameter space: Space available, which may be infinite in either direction.
    /// - Returns: The smaller of the space and the maximum size of the image, in each direction.
    func limit(within space: CGSize) -> CGSize {
        CGSize(width: min(space.width, maximumSize.width), height: min(space.height, maximumSize.height))
    }

    /// Returns the size to display the picture at.
    /// - Parameter space: Space available, which may be infinite in either direction.
    /// - Returns: `nil` when the image doesn't have a size, so it depends on the picture.
    func size(within space: CGSize) -> CGSize? {
        let limit = limit(within: space)
        if isFixed { return limit }
        guard let actualSize else { return nil }

        let scale = min(1, limit.width / actualSize.width, limit.height / actualSize.height)
        return CGSize(width: actualSize.width * scale, height: actualSize.height * scale)
    }

    /// Returns the length for a number of pixels.
    /// - Parameters:
    ///   - pixels: Number of pixels.
    ///   - units: Units the number is in, which are pixels when `nil`.
    /// - Returns: `nil` if there is no such length, or it isn't in pixels.
    private static func length(_ pixels: Int?, units: Entry.Image.Unit? = nil) -> CGFloat? {
        guard let pixels, pixels > 0, units == nil || units == .pixels else { return nil }

        return CGFloat(pixels)
    }
}

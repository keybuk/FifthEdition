//
//  CGImage+Loading.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/28/26.
//

import CoreGraphics
import Foundation
import ImageIO

extension CGImage {
    /// Loads a picture, ready to be displayed.
    ///
    /// The largest maps have almost 100 million pixels, so the picture is decoded here rather than when it is drawn,
    /// which would be on the main thread.
    /// - Parameter url: Location of the picture.
    /// - Returns: Decoded picture, or `nil` if there isn't one at the location.
    /// - Throws: An error if the location can't be read.
    static func load(from url: URL) async throws -> CGImage? {
        let (data, _) = try await URLSession.shared.data(from: url)
        guard let source = CGImageSourceCreateWithData(data as CFData, nil) else { return nil }

        let options = [kCGImageSourceShouldCacheImmediately: true] as CFDictionary
        return CGImageSourceCreateImageAtIndex(source, 0, options)
    }
}

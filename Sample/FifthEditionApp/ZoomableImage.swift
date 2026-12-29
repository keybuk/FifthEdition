//
//  ZoomableImage.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/28/26.
//

import SwiftUI

/// View displaying a picture that can be panned and zoomed.
///
/// The whole picture is displayed at first. Pinching zooms it, scrolling or dragging moves it, and a double tap or
/// click zooms in there, or back to the whole picture.
///
/// SwiftUI's `ScrollView` doesn't zoom, so this is a scroll view of UIKit or AppKit.
struct ZoomableImage {
    /// Picture to display.
    private let picture: CGImage

    /// Creates a view of a picture.
    /// - Parameter picture: Picture to display.
    init(_ picture: CGImage) {
        self.picture = picture
    }
}

#if os(macOS)
extension ZoomableImage: NSViewRepresentable {
    func makeNSView(context _: Context) -> ZoomingScrollView {
        ZoomingScrollView(picture: picture)
    }

    func updateNSView(_: ZoomingScrollView, context _: Context) {}
}
#else
extension ZoomableImage: UIViewRepresentable {
    func makeUIView(context _: Context) -> ZoomingScrollView {
        ZoomingScrollView(picture: picture)
    }

    func updateUIView(_: ZoomingScrollView, context _: Context) {}
}
#endif

#Preview {
    let context = CGContext(
        data: nil,
        width: 1200,
        height: 800,
        bitsPerComponent: 8,
        bytesPerRow: 0,
        space: CGColorSpaceCreateDeviceRGB(),
        bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue,
    )
    context?.setFillColor(CGColor(red: 0.5, green: 0.1, blue: 0.1, alpha: 1))
    context?.fillEllipse(in: CGRect(x: 0, y: 0, width: 1200, height: 800))

    return Group {
        if let picture = context?.makeImage() {
            ZoomableImage(picture)
        }
    }
}

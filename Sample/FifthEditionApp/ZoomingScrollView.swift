//
//  ZoomingScrollView.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/28/26.
//

import SwiftUI

private extension CGSize {
    /// Largest scale of any picture, unless the whole of it needs more.
    static let maximumScale: CGFloat = 4

    /// Returns the scale at which a picture of this size fits a space, without making a small one larger.
    /// - Parameter space: Space available.
    /// - Returns: Scale that is no more than 1.
    func scale(fitting space: CGSize) -> CGFloat {
        guard width > 0, height > 0, space.width > 0, space.height > 0 else { return 1 }
        return min(1, space.width / width, space.height / height)
    }
}

#if os(macOS)
/// Scroll view of a picture that can be zoomed.
final class ZoomingScrollView: NSScrollView {
    /// Size of the picture, with each pixel as a point.
    private let pictureSize: CGSize

    /// Creates a scroll view.
    /// - Parameter picture: Picture to display.
    init(picture: CGImage) {
        pictureSize = CGSize(width: picture.width, height: picture.height)
        super.init(frame: .zero)

        let imageView = NSImageView(image: NSImage(cgImage: picture, size: pictureSize))
        imageView.frame.size = pictureSize

        contentView = CenteringClipView()
        documentView = imageView
        allowsMagnification = true
        autohidesScrollers = true
        contentView.drawsBackground = false
        drawsBackground = false
        hasHorizontalScroller = true
        hasVerticalScroller = true
        maxMagnification = CGSize.maximumScale

        // A mouse has no gestures for scrolling sideways or for zooming.
        addGestureRecognizer(NSPanGestureRecognizer(target: self, action: #selector(pan)))
        let doubleClick = NSClickGestureRecognizer(target: self, action: #selector(toggleZoom))
        doubleClick.numberOfClicksRequired = 2
        addGestureRecognizer(doubleClick)
    }

    @available(*, unavailable)
    required init?(coder _: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func setFrameSize(_ newSize: NSSize) {
        let isWholePicture = magnification <= minMagnification
        super.setFrameSize(newSize)

        // The whole picture stays in view as the window changes size, until it has been zoomed.
        minMagnification = pictureSize.scale(fitting: contentSize)
        if isWholePicture || magnification < minMagnification {
            magnification = minMagnification
        }
    }

    /// Moves the picture with the pointer.
    /// - Parameter recognizer: Recognizer of the drag.
    @objc private func pan(_ recognizer: NSPanGestureRecognizer) {
        let translation = recognizer.translation(in: documentView)
        recognizer.setTranslation(.zero, in: documentView)

        let bounds = contentView.bounds.offsetBy(dx: -translation.x, dy: -translation.y)
        contentView.scroll(to: contentView.constrainBoundsRect(bounds).origin)
        reflectScrolledClipView(contentView)
    }

    /// Zooms in where the picture was clicked, or back to the whole picture.
    /// - Parameter recognizer: Recognizer of the clicks.
    @objc private func toggleZoom(_ recognizer: NSClickGestureRecognizer) {
        let scale = magnification > minMagnification ? minMagnification : max(1, minMagnification * 2)
        animator().setMagnification(scale, centeredAt: recognizer.location(in: documentView))
    }
}

/// View that keeps a document that is smaller than it in the center.
private final class CenteringClipView: NSClipView {
    override func constrainBoundsRect(_ proposedBounds: NSRect) -> NSRect {
        var bounds = super.constrainBoundsRect(proposedBounds)
        guard let documentView else { return bounds }

        if bounds.width > documentView.frame.width {
            bounds.origin.x = (documentView.frame.width - bounds.width) / 2
        }
        if bounds.height > documentView.frame.height {
            bounds.origin.y = (documentView.frame.height - bounds.height) / 2
        }
        return bounds
    }
}
#else
/// Scroll view of a picture that can be zoomed.
final class ZoomingScrollView: UIScrollView {
    /// View of the picture.
    private let imageView: UIImageView

    /// Size of the picture, with each pixel as a point.
    private let pictureSize: CGSize

    /// Size that the picture was last fitted to.
    private var fittedSize = CGSize.zero

    /// Creates a scroll view.
    /// - Parameter picture: Picture to display.
    init(picture: CGImage) {
        imageView = UIImageView(image: UIImage(cgImage: picture))
        pictureSize = CGSize(width: picture.width, height: picture.height)
        super.init(frame: .zero)

        addSubview(imageView)
        contentInsetAdjustmentBehavior = .never
        contentSize = pictureSize
        delegate = self
        maximumZoomScale = CGSize.maximumScale

        let doubleTap = UITapGestureRecognizer(target: self, action: #selector(toggleZoom))
        doubleTap.numberOfTapsRequired = 2
        addGestureRecognizer(doubleTap)
    }

    @available(*, unavailable)
    required init?(coder _: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func layoutSubviews() {
        super.layoutSubviews()

        // The whole picture stays in view as the window changes size, until it has been zoomed.
        if bounds.size != fittedSize {
            let isWholePicture = fittedSize == .zero || zoomScale <= minimumZoomScale
            fittedSize = bounds.size
            minimumZoomScale = pictureSize.scale(fitting: bounds.size)
            if isWholePicture || zoomScale < minimumZoomScale {
                zoomScale = minimumZoomScale
            }
        }

        // A picture that is smaller than the space is kept in the center of it.
        let horizontalInset = max(0, (bounds.width - contentSize.width) / 2)
        let verticalInset = max(0, (bounds.height - contentSize.height) / 2)
        let inset = UIEdgeInsets(
            top: verticalInset,
            left: horizontalInset,
            bottom: verticalInset,
            right: horizontalInset,
        )
        if contentInset != inset {
            contentInset = inset
        }
    }

    /// Zooms in where the picture was tapped, or back to the whole picture.
    /// - Parameter recognizer: Recognizer of the taps.
    @objc private func toggleZoom(_ recognizer: UITapGestureRecognizer) {
        guard zoomScale <= minimumZoomScale else {
            setZoomScale(minimumZoomScale, animated: true)
            return
        }

        let scale = max(1, minimumZoomScale * 2)
        let center = recognizer.location(in: imageView)
        let size = CGSize(width: bounds.width / scale, height: bounds.height / scale)
        let origin = CGPoint(x: center.x - size.width / 2, y: center.y - size.height / 2)
        zoom(to: CGRect(origin: origin, size: size), animated: true)
    }
}

extension ZoomingScrollView: UIScrollViewDelegate {
    func viewForZooming(in _: UIScrollView) -> UIView? {
        imageView
    }
}
#endif

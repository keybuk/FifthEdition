//
//  EntryImageLayout.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// Layout that gives the picture of an image its space.
///
/// The space has the size that ``EntryImageSize`` gives it, or that of the picture when the image doesn't have a size.
/// The first view in the layout isn't displayed, and has the largest height that the picture can have. The second is
/// the picture:
/// ```swift
/// EntryImageLayout(size: EntryImageSize(image)) {
///     EntryImageRuler()
///     Color.gray
/// }
/// ```
struct EntryImageLayout {
    /// Size to display the picture at.
    private let size: EntryImageSize

    /// Creates a layout.
    /// - Parameter size: Size to display the picture at.
    init(size: EntryImageSize) {
        self.size = size
    }
}

extension EntryImageLayout: Layout {
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache _: inout ()) -> CGSize {
        guard subviews.count == 2 else { return .zero }

        // A ruler has no height when there is nothing around the view to measure.
        let height = subviews[0].sizeThatFits(.unspecified).height
        let space = CGSize(
            width: proposal.width ?? .infinity,
            height: min(height > 0 ? height : .infinity, proposal.height ?? .infinity),
        )
        if let size = size.size(within: space) {
            return size
        }

        // A picture that can be any size fills what it is proposed, so it can't be proposed an infinite length.
        let limit = size.limit(within: space)
        let picture = subviews[1].sizeThatFits(ProposedViewSize(
            width: limit.width.isFinite ? limit.width : nil,
            height: limit.height.isFinite ? limit.height : nil,
        ))
        return CGSize(width: min(picture.width, limit.width), height: min(picture.height, limit.height))
    }

    func placeSubviews(in bounds: CGRect, proposal _: ProposedViewSize, subviews: Subviews, cache _: inout ()) {
        guard subviews.count == 2 else { return }

        subviews[0].place(at: bounds.origin, proposal: .unspecified)
        subviews[1].place(
            at: CGPoint(x: bounds.midX, y: bounds.midY),
            anchor: .center,
            proposal: ProposedViewSize(bounds.size),
        )
    }
}

/// View that measures the largest height that a picture can have, for ``EntryImageLayout``.
///
/// This is a little over half of the height of the scroll view or window it is in, so that a tall picture can be seen
/// all at once along with some of the text around it. It has no height where the environment value `limitsImageHeight`
/// is `false`.
struct EntryImageRuler: View {
    /// Whether pictures have a largest height.
    @Environment(\.limitsImageHeight) private var limitsImageHeight

    var body: some View {
        if limitsImageHeight {
            Color.clear
                .frame(width: 0)
                .containerRelativeFrame(.vertical) { height, _ in height * 0.6 }
                .accessibilityHidden(true)
                .allowsHitTesting(false)
        } else {
            Color.clear
                .frame(width: 0, height: 0)
        }
    }
}

extension EnvironmentValues {
    /// Whether the height of a picture is limited by that of the scroll view or window it is in.
    ///
    /// This is `false` within a scroll view that is as tall as its content, which can't also limit its content.
    @SwiftUI.Entry var limitsImageHeight = true
}

#Preview("Wide") {
    ScrollView {
        EntryImageLayout(size: EntryImageSize(.init(href: .path("wide.webp"), width: 1200, height: 400))) {
            EntryImageRuler()
            Color.gray
        }
    }
    .frame(width: 400, height: 400)
}

#Preview("Tall") {
    ScrollView {
        EntryImageLayout(size: EntryImageSize(.init(href: .path("tall.webp"), width: 400, height: 1200))) {
            EntryImageRuler()
            Color.gray
        }
    }
    .frame(width: 400, height: 400)
}

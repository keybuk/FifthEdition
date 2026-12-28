//
//  EntryGalleryLayout.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import SwiftUI

/// Layout that arranges the images of a gallery in rows.
///
/// The images are of equal width, with a number of them in a row, or fewer where they would be too small to see. The
/// bottoms of the pictures of a row are level, so that their titles are too, and a last row that isn't full is
/// centered.
struct EntryGalleryLayout {
    /// Width that an image is never narrower than, unless it has a row to itself.
    private static let minimumWidth: CGFloat = 140

    /// Space between images.
    private static let spacing: CGFloat = 16

    /// Largest number of images in a row.
    private let columnCount: Int

    /// Creates a layout.
    /// - Parameter columnCount: Largest number of images in a row.
    init(columnCount: Int) {
        self.columnCount = columnCount
    }
}

extension EntryGalleryLayout: Layout {
    /// Images side by side.
    private struct Row {
        /// Indices of the images.
        let indices: Range<Int>

        /// Distance of the bottoms of the pictures from the top of the row.
        let pictureHeight: CGFloat

        /// Height of the row.
        let height: CGFloat
    }

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache _: inout ()) -> CGSize {
        guard !subviews.isEmpty else { return .zero }

        let columns = columns(fitting: proposal.width, count: subviews.count)
        let rows = rows(of: subviews, in: columns)
        return CGSize(
            width: columns.totalWidth,
            height: rows.map(\.height).reduce(0, +) + Self.spacing * CGFloat(rows.count - 1),
        )
    }

    func placeSubviews(in bounds: CGRect, proposal _: ProposedViewSize, subviews: Subviews, cache _: inout ()) {
        let columns = columns(fitting: bounds.width, count: subviews.count)
        let proposal = ProposedViewSize(width: columns.width, height: nil)

        var y = bounds.minY
        for row in rows(of: subviews, in: columns) {
            let x = bounds.midX - columns.width(of: row.indices.count) / 2
            for (column, subview) in subviews[row.indices].enumerated() {
                let pictureHeight = subview.dimensions(in: proposal)[.pictureBottom]
                subview.place(
                    at: CGPoint(x: x + columns.offset(of: column), y: y + row.pictureHeight - pictureHeight),
                    proposal: proposal,
                )
            }
            y += row.height + Self.spacing
        }
    }

    /// Returns the columns for the width of the gallery.
    /// - Parameters:
    ///   - width: Width of the gallery, or `nil` for its ideal width.
    ///   - count: Number of images.
    private func columns(fitting width: CGFloat?, count: Int) -> EqualColumns {
        EqualColumns(
            fitting: width,
            maximumCount: min(count, columnCount),
            minimumWidth: Self.minimumWidth,
            spacing: Self.spacing,
        )
    }

    /// Returns the rows of images.
    /// - Parameters:
    ///   - subviews: Images of the gallery.
    ///   - columns: Columns that the images are in.
    private func rows(of subviews: Subviews, in columns: EqualColumns) -> [Row] {
        stride(from: 0, to: subviews.count, by: columns.count).map { start in
            let indices = start..<min(start + columns.count, subviews.count)
            let dimensions = subviews[indices].map { subview in
                subview.dimensions(in: ProposedViewSize(width: columns.width, height: nil))
            }

            // The tallest picture and the tallest text can be those of different images.
            let pictureHeight = dimensions.map { $0[.pictureBottom] }.max() ?? 0
            let textHeight = dimensions.map { $0.height - $0[.pictureBottom] }.max() ?? 0
            return Row(indices: indices, pictureHeight: pictureHeight, height: pictureHeight + textHeight)
        }
    }
}

extension VerticalAlignment {
    /// Alignment of the bottoms of pictures, above the text below them.
    static let pictureBottom = VerticalAlignment(PictureBottom.self)

    /// Identifier of the alignment of the bottoms of pictures.
    private enum PictureBottom: AlignmentID {
        /// Position in a view without a picture, which has only the text below one.
        static func defaultValue(in context: ViewDimensions) -> CGFloat {
            context[.top]
        }
    }
}

#Preview {
    ScrollView {
        EntryGalleryLayout(columnCount: 3) {
            ForEach([80, 140, 100, 60, 90], id: \.self) { (height: CGFloat) in
                VStack {
                    Rectangle()
                        .fill(.gray)
                        .frame(height: height)
                        .alignmentGuide(.pictureBottom) { $0[.bottom] }
                    Text(verbatim: "Title")
                }
            }
        }
    }
    .frame(width: 500, height: 400)
    .padding()
}

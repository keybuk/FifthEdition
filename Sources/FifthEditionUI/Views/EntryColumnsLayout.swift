//
//  EntryColumnsLayout.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import SwiftUI

/// Layout that arranges the items of a list in columns, which are read down and then across.
///
/// The columns are of equal width, and as short as they can be, as ``BalancedColumns`` makes them. There are fewer
/// columns where they would be too narrow to read.
struct EntryColumnsLayout {
    /// Space between columns.
    private static let columnSpacing: CGFloat = 16

    /// Largest number of columns.
    private let columnCount: Int

    /// Width that a column is never narrower than, unless all of the items are.
    private let minimumWidth: CGFloat

    /// Space between the items of a column.
    private let spacing: CGFloat

    /// Creates a layout.
    /// - Parameters:
    ///   - columnCount: Largest number of columns.
    ///   - minimumWidth: Width that a column is never narrower than, unless all of the items are.
    ///   - spacing: Space between the items of a column.
    init(columnCount: Int, minimumWidth: CGFloat, spacing: CGFloat) {
        self.columnCount = columnCount
        self.minimumWidth = minimumWidth
        self.spacing = spacing
    }
}

extension EntryColumnsLayout: Layout {
    /// Measurements of the items, which are the same for every size of the list.
    struct Cache {
        /// Width of the widest item, when none of its text wraps.
        let idealWidth: CGFloat
    }

    func makeCache(subviews: Subviews) -> Cache {
        // Widths are rounded up, so that text given exactly its ideal width doesn't wrap.
        Cache(idealWidth: subviews.map { $0.sizeThatFits(.unspecified).width.rounded(.up) }.max() ?? 0)
    }

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout Cache) -> CGSize {
        let columns = columns(fitting: proposal.width, idealWidth: cache.idealWidth)
        return CGSize(width: columns.totalWidth, height: balanced(subviews, in: columns).height)
    }

    func placeSubviews(in bounds: CGRect, proposal _: ProposedViewSize, subviews: Subviews, cache: inout Cache) {
        let columns = columns(fitting: bounds.width, idealWidth: cache.idealWidth)
        let proposal = ProposedViewSize(width: columns.width, height: nil)

        for (column, items) in balanced(subviews, in: columns).columns.enumerated() {
            var y = bounds.minY
            for subview in subviews[items] {
                subview.place(at: CGPoint(x: bounds.minX + columns.offset(of: column), y: y), proposal: proposal)
                y += subview.sizeThatFits(proposal).height + spacing
            }
        }
    }

    /// Returns the columns for the width of the list.
    /// - Parameters:
    ///   - width: Width of the list, or `nil` for its ideal width.
    ///   - idealWidth: Width of the widest item.
    private func columns(fitting width: CGFloat?, idealWidth: CGFloat) -> EqualColumns {
        EqualColumns(
            fitting: width,
            maximumCount: columnCount,
            minimumWidth: min(idealWidth, minimumWidth),
            spacing: Self.columnSpacing,
        )
    }

    /// Returns the division of the items between columns.
    /// - Parameters:
    ///   - subviews: Items of the list.
    ///   - columns: Columns to divide them between.
    private func balanced(_ subviews: Subviews, in columns: EqualColumns) -> BalancedColumns {
        let proposal = ProposedViewSize(width: columns.width, height: nil)
        return BalancedColumns(
            heights: subviews.map { $0.sizeThatFits(proposal).height },
            spacing: spacing,
            count: columns.count,
        )
    }
}

#Preview {
    ScrollView {
        EntryColumnsLayout(columnCount: 3, minimumWidth: 160, spacing: 4) {
            ForEach(1..<9) { number in
                Text(verbatim: "Item \(number)")
            }
            Text(verbatim: "An item that is long enough to need more than one line isn't broken between columns.")
        }
    }
    .frame(width: 560, height: 200)
    .padding()
}

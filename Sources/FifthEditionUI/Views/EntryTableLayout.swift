//
//  EntryTableLayout.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import FifthEdition
import SwiftUI

/// Layout that arranges the cells of a table in rows and columns.
///
/// The table fills the width it is given, with its columns as wide as ``TableColumnWidths`` makes them, and wraps the
/// text of its cells to fit. The ideal width of the table is its smallest, so that `ViewThatFits` replaces it with one
/// that scrolls only when a column would be too narrow to read.
///
/// The position of each view within the table is set with ``SwiftUICore/View/entryTableCell(row:column:span:)`` or
/// ``SwiftUICore/View/entryTableRow(_:)``:
/// ```swift
/// EntryTableLayout(columnStyles: table.colStyles, proseWidth: 120) {
///     Color.gray
///         .entryTableRow(0)
///     Text("1")
///         .entryTableCell(row: 0, column: 0)
///     Text("Grasping Tentacles")
///         .entryTableCell(row: 0, column: 1)
/// }
/// ```
struct EntryTableLayout {
    /// Styles of the columns, giving their share of the width of the table.
    private let columnStyles: [Entry.Table.ColumnStyle]

    /// Width of a few words, which a column of text is never narrower than.
    private let proseWidth: CGFloat

    /// Creates a layout.
    /// - Parameters:
    ///   - columnStyles: Styles of the columns, giving their share of the width of the table.
    ///   - proseWidth: Width of a few words, which a column of text is never narrower than.
    init(columnStyles: [Entry.Table.ColumnStyle], proseWidth: CGFloat) {
        self.columnStyles = columnStyles
        self.proseWidth = proseWidth
    }
}

extension EntryTableLayout: Layout {
    /// Measurements of the cells, which are the same for every size of the table.
    struct Cache {
        /// Widths of the columns.
        let columnWidths: TableColumnWidths

        /// Number of rows.
        let rowCount: Int
    }

    func makeCache(subviews: Subviews) -> Cache {
        let columnCount = subviews.reduce(0) { count, subview in
            if case let .cell(_, columns) = subview[Position.self] { max(count, columns.upperBound) } else { count }
        }
        let rowCount = subviews.reduce(0) { count, subview in
            switch subview[Position.self] {
            case let .cell(row, _), let .row(row): max(count, row + 1)
            case nil: count
            }
        }

        // Cells that span columns are placed across them, but don't make them wider. Widths are rounded up, so that
        // text given exactly its ideal width doesn't wrap.
        let ideal = subviews.reduce(into: [CGFloat](repeating: 0, count: columnCount)) { widths, subview in
            guard case let .cell(_, columns) = subview[Position.self], columns.count == 1 else { return }
            let width = subview.sizeThatFits(.unspecified).width.rounded(.up)
            widths[columns.lowerBound] = max(widths[columns.lowerBound], width)
        }
        let shares = (0..<columnCount).map { column -> Double? in
            if column < columnStyles.count { columnStyles[column].width } else { nil }
        }

        return Cache(
            columnWidths: TableColumnWidths(ideal: ideal, minimum: proseWidth, shares: shares),
            rowCount: rowCount,
        )
    }

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout Cache) -> CGSize {
        let minimumWidth = cache.columnWidths.minimumWidth
        let width = switch proposal.width {
        case .infinity?: cache.columnWidths.idealWidth
        case let width?: max(width, minimumWidth)
        case nil: minimumWidth
        }
        let heights = rowHeights(
            of: subviews,
            columnWidths: cache.columnWidths.columnWidths(fitting: width),
            rowCount: cache.rowCount,
        )
        return CGSize(width: width, height: heights.reduce(0, +))
    }

    func placeSubviews(in bounds: CGRect, proposal _: ProposedViewSize, subviews: Subviews, cache: inout Cache) {
        let columnWidths = cache.columnWidths.columnWidths(fitting: bounds.width)
        let heights = rowHeights(of: subviews, columnWidths: columnWidths, rowCount: cache.rowCount)

        for subview in subviews {
            let row: Int
            let x: CGFloat
            let width: CGFloat
            switch subview[Position.self] {
            case let .cell(cellRow, columns):
                row = cellRow
                x = columnWidths[..<columns.lowerBound].reduce(0, +)
                width = columnWidths[columns].reduce(0, +)
            case let .row(backgroundRow):
                row = backgroundRow
                x = 0
                width = bounds.width
            case nil:
                continue
            }

            subview.place(
                at: CGPoint(x: bounds.minX + x, y: bounds.minY + heights[..<row].reduce(0, +)),
                proposal: ProposedViewSize(width: width, height: heights[row]),
            )
        }
    }

    /// Returns the height of each row, which is that of its tallest cell.
    /// - Parameters:
    ///   - subviews: Views in the table.
    ///   - columnWidths: Width of each column.
    ///   - rowCount: Number of rows.
    /// - Returns: Height of each row.
    private func rowHeights(of subviews: Subviews, columnWidths: [CGFloat], rowCount: Int) -> [CGFloat] {
        subviews.reduce(into: [CGFloat](repeating: 0, count: rowCount)) { heights, subview in
            guard case let .cell(row, columns) = subview[Position.self] else { return }
            let width = columnWidths[columns].reduce(0, +)
            let height = subview.sizeThatFits(ProposedViewSize(width: width, height: nil)).height
            heights[row] = max(heights[row], height)
        }
    }
}

private extension EntryTableLayout {
    /// Position of a view within a table.
    enum Position: LayoutValueKey {
        /// Cell of a row, across one or more columns.
        case cell(row: Int, columns: Range<Int>)

        /// Background of a row, across all of the columns.
        case row(Int)

        /// Position of a view that hasn't been given one, which isn't placed.
        static let defaultValue: Self? = nil
    }
}

extension View {
    /// Sets the position of this view as a cell of an ``EntryTableLayout``.
    /// - Parameters:
    ///   - row: Index of the row.
    ///   - column: Index of the first column.
    ///   - span: Number of columns the cell is placed across.
    func entryTableCell(row: Int, column: Int, span: Int = 1) -> some View {
        layoutValue(
            key: EntryTableLayout.Position.self,
            value: .cell(row: row, columns: column..<(column + max(span, 1))),
        )
    }

    /// Sets the position of this view as the background of a row of an ``EntryTableLayout``.
    /// - Parameter row: Index of the row.
    func entryTableRow(_ row: Int) -> some View {
        layoutValue(key: EntryTableLayout.Position.self, value: .row(row))
    }
}

#Preview {
    ScrollView {
        EntryTableLayout(columnStyles: ["col-2 text-center", "col-5", "col-5"], proseWidth: 120) {
            Color.secondary.opacity(0.2)
                .entryTableRow(1)

            Text(verbatim: "Spans all of the columns")
                .entryTableCell(row: 0, column: 0, span: 3)

            Text(verbatim: "1")
                .entryTableCell(row: 1, column: 0)
            Text(verbatim: "Short")
                .entryTableCell(row: 1, column: 1)
            Text(verbatim: "A cell of text that is long enough to need more than one line in most widths of the table.")
                .entryTableCell(row: 1, column: 2)

            Text(verbatim: "2")
                .entryTableCell(row: 2, column: 0)
            Text(verbatim: "Another")
                .entryTableCell(row: 2, column: 1)
            Text(verbatim: "Short")
                .entryTableCell(row: 2, column: 2)
        }
    }
    .frame(width: 400)
    .padding()
}

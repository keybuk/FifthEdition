//
//  EqualColumns.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import CoreGraphics

/// Columns of equal width that fill the width of a view.
///
/// There are as many columns as were asked for, unless that would make them narrower than a minimum width, when there
/// are as many as fit. There is always at least one.
struct EqualColumns: Equatable, Sendable {
    /// Number of columns.
    let count: Int

    /// Space between columns.
    let spacing: CGFloat

    /// Width of each column.
    let width: CGFloat

    /// Creates the columns for the width of a view.
    /// - Parameters:
    ///   - totalWidth: Width to fill, or `nil` for the smallest that holds every column.
    ///   - maximumCount: Largest number of columns.
    ///   - minimumWidth: Smallest width of each column, when there is more than one.
    ///   - spacing: Space between columns.
    init(fitting totalWidth: CGFloat?, maximumCount: Int, minimumWidth: CGFloat, spacing: CGFloat) {
        self.spacing = spacing

        let maximumCount = max(maximumCount, 1)
        let idealWidth = minimumWidth * CGFloat(maximumCount) + spacing * CGFloat(maximumCount - 1)
        guard let totalWidth, totalWidth.isFinite, minimumWidth + spacing > 0 else {
            count = maximumCount
            width = minimumWidth
            return
        }

        // Rounding can't take a column from a view that is exactly wide enough.
        count = if totalWidth >= idealWidth {
            maximumCount
        } else {
            max(Int((totalWidth + spacing) / (minimumWidth + spacing)), 1)
        }
        width = max((totalWidth - spacing * CGFloat(count - 1)) / CGFloat(count), 0)
    }

    /// Width of all of the columns, and the space between them.
    var totalWidth: CGFloat {
        width(of: count)
    }

    /// Returns the position of the leading edge of a column.
    /// - Parameter column: Index of the column.
    func offset(of column: Int) -> CGFloat {
        (width + spacing) * CGFloat(column)
    }

    /// Returns the width of a number of columns, and the space between them.
    /// - Parameter count: Number of columns.
    func width(of count: Int) -> CGFloat {
        width * CGFloat(count) + spacing * CGFloat(max(count - 1, 0))
    }
}

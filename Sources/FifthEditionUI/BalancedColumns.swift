//
//  BalancedColumns.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import CoreGraphics

/// Division of the items of a list between columns, which are read down and then across.
///
/// The columns are as short as they can be without breaking an item or changing the order of the items. There are fewer
/// columns than asked for when the items don't need them all.
struct BalancedColumns: Equatable, Sendable {
    /// Indices of the items in each column.
    let columns: [Range<Int>]

    /// Height of the tallest column.
    let height: CGFloat

    /// Creates the division of items between columns.
    /// - Parameters:
    ///   - heights: Height of each item.
    ///   - spacing: Space between the items of a column.
    ///   - count: Largest number of columns.
    init(heights: [CGFloat], spacing: CGFloat, count: Int) {
        // No column can be shorter than the tallest item, or than an equal share of all of them.
        let count = max(count, 1)
        let total = Self.height(of: heights[...], spacing: spacing) - spacing * CGFloat(count - 1)
        var limit = max(heights.max() ?? 0, total / CGFloat(count))
        var columns = Self.columns(of: heights, spacing: spacing, limit: limit)

        // While there are too many, make the columns only as tall as lets one of them take another item.
        while columns.count > count {
            let limits = columns.dropLast().map { column in
                Self.height(of: heights[column.lowerBound...column.upperBound], spacing: spacing)
            }
            limit = limits.reduce(.infinity, min)
            columns = Self.columns(of: heights, spacing: spacing, limit: limit)
        }

        self.columns = columns
        height = columns.map { Self.height(of: heights[$0], spacing: spacing) }.max() ?? 0
    }

    /// Returns the columns made by filling each with items before starting the next.
    /// - Parameters:
    ///   - heights: Height of each item.
    ///   - spacing: Space between the items of a column.
    ///   - limit: Largest height of a column, unless that has only one item.
    private static func columns(of heights: [CGFloat], spacing: CGFloat, limit: CGFloat) -> [Range<Int>] {
        heights.indices.reduce(into: []) { columns, index in
            if let column = columns.last, height(of: heights[column.lowerBound...index], spacing: spacing) <= limit {
                columns[columns.count - 1] = column.lowerBound..<(index + 1)
            } else {
                columns.append(index..<(index + 1))
            }
        }
    }

    /// Returns the height of a column of items.
    /// - Parameters:
    ///   - heights: Height of each item.
    ///   - spacing: Space between the items.
    private static func height(of heights: ArraySlice<CGFloat>, spacing: CGFloat) -> CGFloat {
        heights.reduce(0, +) + spacing * CGFloat(max(heights.count - 1, 0))
    }
}

//
//  TableColumnWidths.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import CoreGraphics

/// Widths of the columns of a table, for any width of the table.
///
/// Each column has an ideal width, at which none of its cells wrap, and a minimum width, below which its text would be
/// hard to read. Every column has at least its minimum. The rest of the width of the table is shared between the
/// columns in proportion to the shares that the style of the table gives them, and a column that has reached its ideal
/// width takes no more until all of the columns have.
struct TableColumnWidths: Equatable, Sendable {
    /// Width of each column at which none of its cells wrap.
    private let ideal: [CGFloat]

    /// Smallest width of each column.
    private let minimum: [CGFloat]

    /// Share of the width of the table for each column.
    private let shares: [Double]

    /// Creates the widths of the columns of a table.
    ///
    /// All of the arrays have a value for each column.
    ///
    /// - Parameters:
    ///   - ideal: Width of each column at which none of its cells wrap.
    ///   - minimum: Smallest width of each column, used in place of the ideal width when that is larger.
    ///   - shares: Share of the width of the table for each column, from 0 to 1, or `nil` for the columns that divide
    ///     what the others leave.
    init(ideal: [CGFloat], minimum: CGFloat, shares: [Double?]) {
        self.ideal = ideal
        self.minimum = ideal.map { min($0, minimum) }

        // When the others leave nothing, a column without a share has an equal one.
        let given = shares.compactMap(\.self)
        let remaining = 1 - given.reduce(0, +)
        let missing = Double(shares.count - given.count)
        let share = if remaining > 0 { remaining / missing } else { 1 / Double(shares.count) }
        self.shares = shares.map { $0 ?? share }
    }

    /// Width of the table at which none of its cells wrap.
    var idealWidth: CGFloat {
        ideal.reduce(0, +)
    }

    /// Smallest width of the table.
    var minimumWidth: CGFloat {
        minimum.reduce(0, +)
    }

    /// Returns the width of each column.
    /// - Parameter width: Width of the table.
    /// - Returns: Widths that add up to the width of the table, or to its minimum width when that is larger.
    func columnWidths(fitting width: CGFloat) -> [CGFloat] {
        guard width < idealWidth else {
            return share(width - idealWidth, between: Array(ideal.indices), of: ideal)
        }

        var widths = minimum
        var growing = ideal.indices.filter { widths[$0] < ideal[$0] }
        while !growing.isEmpty {
            let spare = width - widths.reduce(0, +)
            guard spare > 0 else { break }

            // Columns that would pass their ideal width stop there, and the others share what they leave.
            let shared = share(spare, between: growing, of: widths)
            let filled = growing.filter { shared[$0] >= ideal[$0] }
            guard !filled.isEmpty else { return shared }

            for column in filled {
                widths[column] = ideal[column]
            }
            growing.removeAll { filled.contains($0) }
        }
        return widths
    }

    /// Returns the width of each column after sharing extra width between some of them.
    /// - Parameters:
    ///   - extra: Width to share.
    ///   - columns: Indices of the columns that share it.
    ///   - widths: Width of each column before.
    /// - Returns: Width of each column after.
    private func share(_ extra: CGFloat, between columns: [Int], of widths: [CGFloat]) -> [CGFloat] {
        let total = columns.map { shares[$0] }.reduce(0, +)
        return columns.reduce(into: widths) { widths, column in
            widths[column] += extra * shares[column] / total
        }
    }
}

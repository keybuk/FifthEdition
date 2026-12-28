//
//  Entry+Table+Rolls.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension Entry.Table.Label {
    /// Creates the label of a column of rolls.
    ///
    /// A count of one is left out of the label, so that percentile dice are "d100".
    ///
    /// - Parameter dice: Dice rolled on the table, or `nil` for a blank label.
    init(rolling dice: Dice?) {
        guard let dice else {
            self = .string("")
            return
        }

        // {@dice 1d100|d100}
        let text = dice.string.replacing(/\b1d/, with: "d")
        self = .string("{@dice \(dice.string)|\(text)}")
    }
}

extension Entry.Table.Cell.Roll {
    /// Creates the rolls that a cell matches from those that match a row.
    ///
    /// Percentile rolls have two digits, from "01" to "00".
    ///
    /// - Parameters:
    ///   - rolls: Rolls that match the row.
    ///   - dice: Dice rolled on the table.
    init(matching rolls: ClosedRange<Int>, of dice: Dice?) {
        let isPercentile = dice == .dice(.d100)
        let pad = isPercentile ? true : nil
        let highest = isPercentile && rolls.upperBound == 100 ? 0 : rolls.upperBound

        self = if rolls.lowerBound == rolls.upperBound {
            .exact(highest, pad: pad)
        } else {
            .range(min: rolls.lowerBound, max: highest, pad: pad)
        }
    }
}

//
//  Date+Calendar.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension Date {
    /// Initialize with a calendar date, at midnight in the current time zone.
    /// - Parameters:
    ///   - year: Year of the date.
    ///   - month: Month of the year, from 1 to 12.
    ///   - day: Day of the month, from 1.
    init(year: Int, month: Int, day: Int) {
        self = DateComponents(calendar: Calendar(identifier: .iso8601), year: year, month: month, day: day).date!
    }
}

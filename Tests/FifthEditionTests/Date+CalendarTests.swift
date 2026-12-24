//
//  Date+CalendarTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct DateCalendarTests {
    @Test
    func `init(year:month:day:) sets calendar date`() {
        let date = Date(year: 2019, month: 12, day: 2)
        #expect(date.formatted(Date.formatStyle) == "2019-12-02")
    }
}

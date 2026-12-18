//
//  String+FormatStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/28/26.
//

import Foundation

public struct StringStyle: FormatStyle, Sendable {
    /// Formats a value, using this style.
    public func format(_ value: String) -> String {
        value
    }
}

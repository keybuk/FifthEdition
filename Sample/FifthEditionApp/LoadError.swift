//
//  LoadError.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import Foundation

/// Error reading a file of the 5etools data.
struct LoadError: Error {
    /// Path of the file within the 5etools source.
    let path: String

    /// Error reading or decoding the file.
    let underlyingError: any Error
}

extension LoadError: LocalizedError {
    var errorDescription: String? {
        String(localized: "“\(path)” can’t be read.",
               comment: "Title of an alert. The argument is the path of a file.")
    }

    var recoverySuggestion: String? {
        // Decoding errors say where the problem is only in their description.
        String(describing: underlyingError)
    }
}

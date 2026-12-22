//
//  CopyError.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

/// Error making a change that a copy describes.
public enum CopyError: Error, Equatable, Hashable, Sendable {
    // Each case is one that 5etools also fails on.

    /// A regular expression is not valid.
    case invalidPattern(String)
}

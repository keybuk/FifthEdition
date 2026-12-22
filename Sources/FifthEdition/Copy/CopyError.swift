//
//  CopyError.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

/// Error making a change that a copy describes, in each case one that 5etools also fails on.
public enum CopyError: Error, Equatable, Hashable, Sendable {
    /// A regular expression is not valid.
    case invalidPattern(String)
}

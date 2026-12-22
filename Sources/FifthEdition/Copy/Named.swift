//
//  Named.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

/// A value that a copy can find in a list by its name.
public protocol Named {
    /// Name of the value, which a copy can change.
    var name: String { get set }
}

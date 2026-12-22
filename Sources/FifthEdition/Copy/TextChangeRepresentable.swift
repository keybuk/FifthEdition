//
//  TextChangeRepresentable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

/// Description of a change that can stand for a ``TextChange``.
///
/// A list hands a text change to each of its elements in the element's own description of a change, so that a
/// change to the text of every entry reaches each element, whatever else its description can hold.
public protocol TextChangeRepresentable {
    /// Creates a description of a change to text.
    /// - Parameter textChange: Change to the text of the value.
    init(_ textChange: TextChange)
}

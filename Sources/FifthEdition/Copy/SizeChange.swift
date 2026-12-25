//
//  SizeChange.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

/// Change that a copy makes to a creature's size.
public enum SizeChange: Equatable, Hashable, Sendable {
    /// Leaves out every size larger than a limit, making the creature the limit's size when none is left.
    case limit(to: Size)

    /// Removes the note about the size.
    case removeNote
}

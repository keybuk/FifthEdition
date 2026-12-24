//
//  TrapType.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

/// Type of a trap.
public enum TrapType: String, CaseIterable, Sendable {
    /// Trap that acts in turns until it is disabled.
    case complex = "Complex Trap"

    /// Trap of no particular type.
    case general = "Trap"

    /// Emanation of the undead.
    case haunted = "Haunted Trap"

    /// Trap that works by magic.
    case magical = "Magical Trap"

    /// Trap that works by a mechanism.
    case mechanical = "Mechanical Trap"

    /// Trap that acts once when it is triggered.
    case simple = "Simple Trap"
}

public extension TrapType {
    /// Whether the books describe the trap in sections, such as its trigger and its countermeasures.
    ///
    /// Those of Xanathar's Guide to Everything are, and other traps have one description.
    var isDescribedInSections: Bool {
        switch self {
        case .complex, .simple: true
        case .general, .haunted, .magical, .mechanical: false
        }
    }
}

//
//  Edition.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/4/26.
//

import Foundation

/// D&D edition.
///
/// Identifies the 5th edition ruleset that a given entity is written for, either the ``legacy`` 5e (2014) rules, or the
/// ``modern`` 5.5e (2024) rules.
public enum Edition: String, CaseIterable, Codable, Sendable {
    /// 5e (2014) rules.
    case legacy = "classic"

    /// 5.5e (2024) rules.
    case modern = "one"

    /// Alias for the ``legacy`` 5e (2014) edition, as used in the 5etools schema.
    public static let classic = Edition.legacy

    /// Alias for the ``modern`` 5.5e (2024) edition, as used in the 5etools schema.
    public static let one = Edition.modern
}

extension Edition {
    /// Date of publication of the 2024 (5.5e) Player's Handbook.
    private static let modernStartDate = Date(year: 2024, month: 9, day: 17)

    /// Creates the edition that a source published on a date is for.
    /// - Parameter published: Date of publication.
    init(published: Date) {
        self = if published < Self.modernStartDate { .legacy } else { .modern }
    }
}

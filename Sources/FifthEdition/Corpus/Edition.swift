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

/// Common properties of source books and adventures.
public protocol PublishedCorpus: DecodableContent {
    /// Unique identifier used to reference the book or adventure in links.
    var id: String { get set }

    /// Date of publication.
    var published: Date { get set }

    /// Cover image.
    var cover: MediaHref? { get set }

    /// Artist credited for the cover image.
    var coverCredit: String? { get set }

    /// Table of contents.
    var contents: [Contents] { get set }

    /// Text of the book or adventure, with an entry for each item in its table of contents.
    ///
    /// Empty when the text has not been read, see <doc:Parsing#Reading-Books-and-Adventures>.
    var entries: [Entry] { get set }
}

extension Adventure: PublishedCorpus {}
extension Book: PublishedCorpus {}

/// Date of publication of the 2024 (5.5e) Players Handbook.
private let modernEditionStartDate = DateComponents(calendar: Calendar(identifier: .iso8601),
                                                    year: 2024,
                                                    month: 9,
                                                    day: 17).date!

public extension PublishedCorpus {
    /// 5th edition ruleset content applies to.
    var edition: Edition {
        if published < modernEditionStartDate { .legacy } else { .modern }
    }
}

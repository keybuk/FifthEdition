//
//  PublishedCorpus.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/4/26.
//

import Foundation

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

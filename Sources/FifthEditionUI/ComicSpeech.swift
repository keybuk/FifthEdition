//
//  ComicSpeech.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition

/// Part of a comic, with a speaker and what they say.
///
/// The image of a speaker comes before what they say, which lasts until that of the next speaker:
/// ```swift
/// ComicSpeech.speeches(in: [
///     "Later...",
///     .image(.init(href: .path("rick.webp"), style: .comicSpeakerLeft)),
///     "{@comic Roll for initiative, Morty!}",
///     "{@comic Do it!}",
/// ])
/// // Two speeches: one without a speaker, and one of two paragraphs.
/// ```
struct ComicSpeech: Equatable, Sendable {
    /// Image of the speaker, or `nil` for entries that come before the first.
    let speaker: Entry.Image?

    /// Entries for what they say.
    var entries: [Entry]

    /// Returns the speeches that make up a comic.
    /// - Parameter entries: Entries of the comic.
    static func speeches(in entries: [Entry]) -> [Self] {
        entries.reduce(into: []) { speeches, entry in
            if case let .image(image) = entry, image.speakerEdge != nil {
                speeches.append(Self(speaker: image, entries: []))
            } else if speeches.isEmpty {
                speeches.append(Self(speaker: nil, entries: [entry]))
            } else {
                speeches[speeches.count - 1].entries.append(entry)
            }
        }
    }
}

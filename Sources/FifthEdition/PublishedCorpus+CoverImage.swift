//
//  PublishedCorpus+CoverImage.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

public extension PublishedCorpus {
    /// Cover as an image entry, or `nil` when the book or adventure doesn't have a cover.
    ///
    /// The image has the artist of the cover as its credit, and the name of the book or adventure as its
    /// description. It asks to be no more than 300 points wide, the size that covers are made for.
    ///
    /// ```swift
    /// if let image = book.coverImage {
    ///     EntryView(.image(image))
    /// }
    /// ```
    var coverImage: Entry.Image? {
        guard let cover else { return nil }

        return Entry.Image(href: cover, credit: coverCredit, altText: name, maxWidth: 300)
    }
}

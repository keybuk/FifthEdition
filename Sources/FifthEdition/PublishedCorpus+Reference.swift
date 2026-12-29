//
//  PublishedCorpus+Reference.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

public extension PublishedCorpus {
    /// Returns the reference to an entry in the table of contents.
    ///
    /// This is the same reference that a tag for the book or adventure in inline markup has, so an app can open both
    /// in the same way:
    /// ```swift
    /// book.reference(toChapter: 1, header: 0)
    /// // .book(id: "PHB", chapter: 1, section: "Choosing a Race", index: nil)
    /// ```
    ///
    /// - Parameters:
    ///   - chapter: Index of the entry in ``contents``.
    ///   - header: Index of the heading within the entry, or `nil` for the entry itself.
    /// - Returns: `nil` if the table of contents doesn't have the entry or the heading.
    func reference(toChapter chapter: Int, header: Int? = nil) -> MarkupReference? {
        guard contents.indices.contains(chapter),
              let section = contents[chapter].section(ofHeader: header) else { return nil }

        return if Self.entity == .adventure {
            .adventure(id: id, chapter: chapter, section: section.name, index: section.index)
        } else {
            .book(id: id, chapter: chapter, section: section.name, index: section.index)
        }
    }
}

private extension Contents {
    /// Returns the section of a chapter that a heading refers to.
    ///
    /// A heading that doesn't say which of the sections with the same name it is for is for the one after that of
    /// the heading before it. The heading of a stat block is not counted among them.
    ///
    /// - Parameter header: Index of the heading in ``headers``, or `nil` for the chapter as a whole.
    /// - Returns: Name of the section and its index among those with the same name, which are both `nil` for the
    ///   chapter as a whole, and the index is `nil` for the first section with the name. `nil` if there is no such
    ///   heading.
    func section(ofHeader header: Int?) -> (name: String?, index: Int?)? {
        guard let header else { return (nil, nil) }
        guard headers.indices.contains(header) else { return nil }

        let earlier = headers[..<header]
        let heading = headers[header]
        guard heading.statblock == nil else { return (heading.header, nil) }

        let index = heading.index ?? earlier.count {
            $0.statblock == nil && $0.header.lowercased() == heading.header.lowercased()
        }
        return (heading.header, index == 0 ? nil : index)
    }
}

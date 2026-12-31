//
//  CodableContent+Edition.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/31/26.
//

extension CodableContent {
    /// Returns the content with the edition of its source, unless it already has one.
    /// - Parameter editions: Edition of each source.
    /// - Returns: The content, unchanged when it isn't ``PublishedContent``, already has an edition, or its source
    ///   isn't known.
    func inferringEdition(from editions: SourceEditions) -> Self {
        guard var content = self as? any EditionStoring, content._edition == nil,
              let edition = editions[source]
        else { return self }

        content._edition = edition
        if var inferring = content as? any EditionInferring {
            inferring.isEditionInferred = true
            content = inferring
        }
        return content as? Self ?? self
    }
}

extension Array where Element: CodableContent {
    /// Returns the contents, each with the edition of its source, unless it already has one.
    /// - Parameter editions: Edition of each source.
    /// - Returns: The contents in order.
    func inferringEditions(from editions: SourceEditions) -> Self {
        map { $0.inferringEdition(from: editions) }
    }
}

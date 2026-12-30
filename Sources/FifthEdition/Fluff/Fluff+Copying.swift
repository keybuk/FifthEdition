//
//  Fluff+Copying.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/30/26.
//

import Foundation

extension Fluff: CopyableContent {
    /// Identifier that a copy of fluff names its parent by.
    public typealias Identifier = FluffIdentifier

    /// Property that a copy of fluff takes from its parent only when ``Copy/preserve`` holds it.
    ///
    /// Fluff has none of these, so a copy takes everything that it leaves out.
    public typealias PreservableProperty = PrintingProperty
}

extension Fluff: CopyDecodable {
    /// Makes the changes to one property.
    /// - Parameters:
    ///   - key: Key of the property.
    ///   - container: Container that holds the changes, under the key of the property that each is for.
    /// - Throws: `DecodingError` when the changes aren't valid or the property has none, and ``CopyError`` when a
    ///   change can't be made.
    mutating func change(_ key: CodingKeys, from container: KeyedDecodingContainer<CodingKeys>) throws {
        switch key {
        case .entries:
            let changes: [ListChange<Entry>] = try container.decodeChanges(forKey: key)
            for change in changes {
                try entries.apply(change)
            }
        case .images:
            // Images are changed as the entries they are written as.
            let changes: [ListChange<Entry>] = try container.decodeChanges(forKey: key)
            var entries = images.map(Entry.image)
            for change in changes {
                try entries.apply(change)
            }
            images = try entries.map { entry in
                guard case let .image(image) = entry else {
                    throw DecodingError.dataCorruptedError(
                        forKey: key,
                        in: container,
                        debugDescription: "Only images can be added to images",
                    )
                }
                return image
            }
        default:
            throw container.unsupportedChange(forKey: key)
        }
    }

    /// Takes the value of a key that a copy leaves out from the content it copies.
    /// - Parameters:
    ///   - key: Key that the copy leaves out.
    ///   - parent: Content that the copy starts from.
    mutating func inherit(_ key: CodingKeys, from parent: Self) {
        switch key {
        // Identity is always stated by the copy.
        case .name, .shortName, .source, .className, .classSource, .copy, .copyOf: break
        case .preservesName: preservesName = parent.preservesName
        case .images: images = parent.images
        case .entries: entries = parent.entries
        }
    }
}

//
//  LoadedContent.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/25/26.
//

import FifthEdition

/// Content of any number of containers, by kind.
struct LoadedContent: Sendable {
    /// Content of each kind.
    private var contents: [Entity: [any CodableContent]] = [:]

    /// Books and adventures, by source identifier.
    private var sources: [String: Source] {
        let books = contents(of: Book.self).map { Source(id: $0.source, name: $0.name, published: $0.published) }
        let adventures = contents(of: Adventure.self)
            .map { Source(id: $0.source, name: $0.name, published: $0.published) }
        return Dictionary((books + adventures).map { ($0.id, $0) }, uniquingKeysWith: { first, _ in first })
    }

    /// Adds everything in a container.
    /// - Parameter container: Container to add the content of.
    mutating func add<Container: ContentContainer>(_ container: Container) {
        for collection in Container.collections {
            contents[collection.entity, default: []] += collection.content(of: container)
        }
    }

    /// Adds content loaded from other containers.
    /// - Parameter other: Content to add.
    mutating func add(_ other: Self) {
        contents.merge(other.contents, uniquingKeysWith: +)
    }

    /// Returns every feature of a class.
    /// - Returns: Features, by their identifiers.
    func classFeatures() -> [ClassFeature.Identifier: ClassFeature] {
        Dictionary(
            contents(of: ClassFeature.self).map { ($0.identifier, $0) },
            uniquingKeysWith: { first, _ in first },
        )
    }

    /// Returns the content of a kind.
    /// - Parameters:
    ///   - type: Type of the content.
    ///   - entity: Kind of the content, when it differs from the kind of its type.
    /// - Returns: Content, in no particular order.
    func contents<Content: CodableContent>(
        of _: Content.Type,
        entity: Entity = Content.entity,
    ) -> [Content] {
        contents[entity, default: []].compactMap { $0 as? Content }
    }

    /// Returns books or adventures, each in the group of its source.
    /// - Parameter type: Type of the books or adventures.
    /// - Returns: Groups sorted by date of publication.
    func corpusGroups<Corpus: PublishedCorpus>(of type: Corpus.Type) -> [SourceGroup<Corpus>] {
        let sources = sources
        return contents(of: type)
            .map { corpus in
                // An adventure published in a book has the source of the book, which is named for the book.
                let source = sources[corpus.source]
                    ?? Source(id: corpus.source, name: corpus.name, published: corpus.published)
                return SourceGroup(contents: [corpus], source: source)
            }
            .sorted { $0.source < $1.source }
    }

    /// Returns the content of a type, grouped by source.
    /// - Parameter type: Type of the content.
    /// - Returns: Groups sorted by name.
    func groups<Content: PublishedContent>(of type: Content.Type) -> [SourceGroup<Content>] {
        contents(of: type).groupedBySource(sources)
    }

    /// Returns every item, including those that magic variants make, grouped by source.
    /// - Returns: Groups sorted by name.
    func itemGroups() -> [SourceGroup<Item>] {
        let baseItems = contents(of: Item.self, entity: .baseItem)
        let items = contents(of: Item.self) + contents(of: Item.self, entity: .itemGroup)
        let variants = contents(of: MagicVariant.self)

        // The magic is listed on each item that can have it, and by itself, as the books print it.
        let magicItems = variants.flatMap { variant in
            baseItems.compactMap { variant.item(from: $0) }
        } + variants.map(\.item)

        // An item in the data is listed rather than the same one made from a variant, and an item that has the same
        // name as its magic is listed rather than the magic.
        let uniqueItems = Dictionary(
            (baseItems + items + magicItems).map { ($0.uid, $0) },
            uniquingKeysWith: { first, _ in first },
        )
        return uniqueItems.values.groupedBySource(sources)
    }

    /// Returns every species, and the species that each subspecies makes, grouped by source.
    /// - Returns: Groups sorted by name.
    func speciesGroups() -> [SourceGroup<Species>] {
        var species = Dictionary(
            contents(of: Species.self).map { ($0.uid, $0) },
            uniquingKeysWith: { first, _ in first },
        )
        let mergedSpecies = contents(of: Subspecies.self).compactMap { species[$0.species]?.merging($0) }

        // A subspecies without a name of its own, such as that of the human, takes the place of its species.
        species.merge(mergedSpecies.map { ($0.uid, $0) }, uniquingKeysWith: { _, merged in merged })
        return species.values.groupedBySource(sources)
    }

    /// Returns every feature of a subclass.
    /// - Returns: Features, by their identifiers.
    func subclassFeatures() -> [SubclassFeature.Identifier: SubclassFeature] {
        Dictionary(
            contents(of: SubclassFeature.self).map { ($0.identifier, $0) },
            uniquingKeysWith: { first, _ in first },
        )
    }
}

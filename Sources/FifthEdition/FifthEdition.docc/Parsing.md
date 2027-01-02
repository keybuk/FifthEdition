# Parsing Containers

Find the data files of a container, decode them, and handle copies, versions, and variants of the content inside.

## Overview

The 5etools data is a directory of files, each of which decodes to a container such as ``Bestiary`` or ``Feats``. A
container that conforms to ``ContentContainer`` says what kinds of content it holds, and where the files of each are, so
that the same code can load any of them. Loading one takes up to four steps:

1. Find the files from the ``ContentCollection/location`` of each of the ``ContentContainer/collections``.
2. Decode each file, supplying any content from other files that it copies.
3. Read the content from each of the ``ContentContainer/collections``.
4. Make the content that comes from combining two others, such as a +1 Longsword.

The examples use a decoder, and the URL of the root of the 5etools source archive:

```swift
let decoder = JSONDecoder()
let sourceURL = URL(filePath: "5etools-src", directoryHint: .isDirectory)
```

``Homebrew`` holds content of many kinds that is published together, and isn't found at a fixed place in the data, so
its collections have no location. Find its files yourself, and then handle it like any other container. ``SpellSources``
doesn't conform, because it holds no content of its own.

## Finding Files

A ``ContentLocation`` is either a single file shared by every source, or an ``Index`` that lists a file for each of
them. These functions return the files for both:

```swift
func fileURLs(at location: ContentLocation) throws -> [URL] {
    switch location {
    case let .indexed(indexPath, basePath):
        let indexData = try Data(contentsOf: sourceURL.appending(path: indexPath))
        let index = try decoder.decode(Index.self, from: indexData)
        return index.entries.values.sorted().map { path in
            sourceURL.appending(path: basePath).appending(path: path)
        }
    case let .shared(path):
        return [sourceURL.appending(path: path)]
    }
}

func fileURLs<Container: ContentContainer>(of _: Container.Type) throws -> [URL] {
    try Set(Container.collections.compactMap(\.location)).flatMap(fileURLs(at:))
}
```

Most collections of a container are in the same files, but some, such as fluff, have files of their own. Each file
decodes to the container, with only the collections that are in the file.

To load only some sources from an index, look them up by the keys of ``Index/entries`` instead.

## Decoding a Container

Little of the content says whether it is for the 2014 or the 2024 rules, but its source does. ``Books`` and
``Adventures`` hold when each was published, so decode those first, and make the ``SourceEditions`` from them. They hold
the edition of every book and adventure, and of each of the ``UnlistedSources``:

```swift
let books = try decoder.decode(Books.self, from: Data(contentsOf: fileURLs(at: Books.location)[0]))
let adventures = try decoder.decode(Adventures.self, from: Data(contentsOf: fileURLs(at: Adventures.location)[0]))
let editions = SourceEditions(books: books, adventures: adventures)
```

Every other container needs these to decode, and gives its content the ``PublishedContent/edition`` of its source. Any
``PublishedContentContainer`` can be loaded in the same way:

```swift
func load<Container: PublishedContentContainer>(_: Container.Type) throws -> [Container] {
    try fileURLs(of: Container.self).map { url in
        try decoder.decode(Container.self, from: Data(contentsOf: url), configuration: editions)
    }
}

let trapsAndHazards = try load(TrapsAndHazards.self)
```

``Homebrew`` says which edition its content is for, so doesn't need these.

### Reading the Content

Each ``ContentCollection`` pairs a property of the container with the kind of content in it. Use them to handle content
without knowing which properties a container has, such as to index it by kind and identity:

```swift
var library: [Entity: [UID: any CodableContent]] = [:]

func add<Container: ContentContainer>(_ container: Container) {
    for collection in Container.collections {
        for content in collection.content(of: container) {
            library[collection.entity, default: [:]][content.uid] = content
        }
    }
}
```

Use the ``ContentCollection/entity`` of the collection, rather than that of the content, because it may be more
specific. The groups of items in ``Items/groups`` are each an ``Item``, but their collection says that they are
`.itemGroup`.

A UID is enough to identify content of every kind but two. Deities may share a name and source with a deity of another
pantheon, and cards with a card of another set. Index those by their ``Deity/identifier`` and ``Card/identifier``.

Everything in a container is ``CodableContent``, with a name and a source. All of it is ``PublishedContent`` too, with
a page and an edition, except for each ``Book`` and ``Adventure``, which are ``PublishedCorpus``. Cast it to use those
properties:

```swift
if let published = content as? any PublishedContent {
    // Use published.page, published.reprintedAs, and so on.
}
```

When the type of the container is known, its properties are simpler, and keep the type of the content:

```swift
for trapsAndHazards in try load(TrapsAndHazards.self) {
    for trap in trapsAndHazards.traps {
        // ...
    }
}
```

## Reading Books and Adventures

``Books`` and ``Adventures`` hold information about each book and adventure, including its table of contents, but not
its text. That is large, and in a file for each, so read it only when it is needed. Decode the file with the books
already loaded as the configuration, and the result is a collection of the one book with its ``Book/entries``:

```swift
func text(of book: Book) throws -> Book? {
    let url = sourceURL.appending(path: Books.entriesPath(for: book))
    return try decoder.decode(Books.self, from: Data(contentsOf: url), configuration: books).books.first
}
```

There is an entry for each item of the table of contents, in the same order:

```swift
for (contents, entry) in zip(book.contents, book.entries) {
    // Show the entry as a chapter named contents.name.
}
```

Adventures work in the same way, with ``Adventures/entriesPath(for:)`` and ``Adventure/entries``. Both containers
conform to ``PublishedCorpusContainer``, so that the same code can read the text of either:

```swift
func loadText<Container: PublishedCorpusContainer>(
    of corpus: Container.Corpus,
    in container: Container,
) throws -> Container {
    let url = sourceURL.appending(path: Container.entriesPath(for: corpus))
    return try decoder.decode(Container.self, from: Data(contentsOf: url), configuration: container)
}
```

``Homebrew`` keeps the text in the same file, so its books and adventures already have their entries.

## Resolving Copies

The books often describe content by how it differs from something else, and so does the data. Content like this is a
``Copy`` of its parent. Decoding resolves it: the copy takes what it leaves out from the parent, and makes its changes,
so that it is as complete as any other content. Its `copyOf` property holds the identity of the parent.

The parent may be in the same file or in another, and a decoder sees only one file at a time. So these containers decode
with a configuration that holds parents from other files, along with the editions. Every copy is resolved, or decoding
throws an ``UnresolvedCopiesError`` that lists the parents that are missing.

These containers have copies:

| Container | Configuration |
| --- | --- |
| ``Backgrounds`` | ``Backgrounds/DecodingConfiguration``, for backgrounds and their fluff |
| ``BastionFacilities`` | ``BastionFacilities/DecodingConfiguration``, for facilities and their fluff |
| ``Bestiary`` | ``Bestiary/DecodingConfiguration``, for creatures and their fluff |
| ``Classes`` | ``Classes/DecodingConfiguration``, for classes, subclasses, and the features and fluff of both |
| ``CultsAndBoons`` | ``CultsAndBoons/DecodingConfiguration``, for cults and boons |
| ``Decks`` | ``Decks/DecodingConfiguration``, for decks and cards |
| ``Deities`` | ``CopyDecodingConfiguration`` of ``Deity`` |
| ``Feats`` | ``Feats/DecodingConfiguration``, for feats and their fluff |
| ``Homebrew`` | ``Homebrew/DecodingConfiguration``, for each kind of content that may be a copy |
| ``Items`` | ``Items/DecodingConfiguration``, for items, groups of items, and the fluff of both |
| ``LegendaryGroups`` | ``CopyDecodingConfiguration`` of ``LegendaryGroup`` |
| ``MagicVariants`` | ``CopyDecodingConfiguration`` of ``MagicVariant`` |
| ``Objects`` | ``Objects/DecodingConfiguration``, for objects and their fluff |
| ``Psionics`` | ``CopyDecodingConfiguration`` of ``Psionic`` |
| ``Recipes`` | ``Recipes/DecodingConfiguration``, for recipes and their fluff |
| ``Rewards`` | ``Rewards/DecodingConfiguration``, for rewards and their fluff |
| ``Spells`` | ``Spells/DecodingConfiguration``, for spells and their fluff |
| ``Taxonomy`` | ``Taxonomy/DecodingConfiguration``, for species, subspecies, and their fluff |
| ``Vehicles`` | ``Vehicles/DecodingConfiguration``, for upgrades to vehicles, and the fluff of vehicles |

Every one conforms to ``CopyableContentContainer``, so that the same code can resolve the copies in any of them.

The fluff in some other containers, such as ``OptionalFeatures``, may be a copy too. All of it is in one file, so those
need no parents, and decode with only the editions.

### Loading Every File

Start from the ``CopyableContentContainer/emptyConfiguration(editions:)`` of the container. Add the content of each file
to it as it decodes, and try the files that needed more again once the rest are done:

```swift
func loadResolvingCopies<Container: CopyableContentContainer>(
    _: Container.Type,
    configuration: Container.DecodingConfiguration,
) throws -> [Container] {
    var configuration = configuration
    var containers: [Container] = []
    var pending = try fileURLs(of: Container.self)
    while !pending.isEmpty {
        var unresolved: [URL] = []
        var unresolvedError: UnresolvedCopiesError?
        for url in pending {
            do {
                let container = try decoder.decode(
                    Container.self,
                    from: Data(contentsOf: url),
                    configuration: configuration,
                )
                container.addParents(to: &configuration)
                containers.append(container)
            } catch let error as UnresolvedCopiesError {
                unresolved.append(url)
                unresolvedError = error
            }
        }

        // Trying again only helps when something new was decoded.
        if unresolved.count == pending.count, let unresolvedError {
            throw unresolvedError
        }
        pending = unresolved
    }
    return containers
}

let feats = try loadResolvingCopies(Feats.self, configuration: Feats.emptyConfiguration(editions: editions))
```

### Supplying Templates

A creature may also apply templates from ``CreatureTemplates``, such as the one that makes a creature a skeleton. Load
``Bestiary`` with a configuration that holds them:

```swift
let templates = try load(CreatureTemplates.self)[0]
var configuration = Bestiary.emptyConfiguration(editions: editions)
configuration.creatures.templates = templates.templates.reduce(into: [:]) { $0[$1.uid] = $1 }
let bestiaries = try loadResolvingCopies(Bestiary.self, configuration: configuration)
```

### Loading One File

To load a single bestiary, use the error to find the others that it needs. ``UnresolvedCopiesError/sources`` holds the
source of every missing parent by kind, and each is a key of the index:

```swift
do {
    bestiary = try decoder.decode(Bestiary.self, from: bestiaryData, configuration: configuration)
} catch let error as UnresolvedCopiesError {
    let sources = error.sources[.creature, default: []]
    // Decode the bestiaries of the sources, and add their creatures to the configuration.
    for otherBestiary in otherBestiaries {
        otherBestiary.addParents(to: &configuration)
    }
    bestiary = try decoder.decode(Bestiary.self, from: bestiaryData, configuration: configuration)
}
```

Those bestiaries may hold copies too, so decode them in the same way.

``Homebrew`` may copy content of many kinds from the books. Use the sources of each kind, such as `.creature` and
`.spell`, to find the files that hold it, and add their content to the part of the configuration for that kind:

```swift
bestiary.addParents(to: &configuration.creatures)
spells.addParents(to: &configuration.spells)
```

``Homebrew/addParents(_:of:to:)`` adds content of any kind to the right part, without naming each.

Keep the ``ContentCollection/location`` of every collection by its kind, to know which files those are:

```swift
func locations<Container: ContentContainer>(of _: Container.Type) -> [Entity: ContentLocation] {
    Container.collections.reduce(into: [:]) { $0[$1.entity] = $1.location }
}

let knownLocations = locations(of: Bestiary.self).merging(locations(of: Spells.self)) { $1 }
for (entity, sources) in error.sources {
    guard let location = knownLocations[entity] else { continue }
    // Decode the files of the sources at the location.
}
```

### Supplying Stored Content

An app that stores the content it loads doesn't need to decode the files that hold the parents again. Read the content
of the missing parents from the store instead, for each of the ``ContentContainer/collections`` of the container, and
add it to the configuration:

```swift
for collection in Container.collections {
    guard let sources = error.sources[collection.entity] else { continue }
    // Fetch the stored content of that kind from the sources.
    Container.addParents(storedContent, of: collection.entity, to: &configuration)
}
```

Pass the ``ContentCollection/entity`` of the collection rather than that of the content, because ``Items`` holds groups
of items apart from the rest, and each of both is an ``Item``.

### Storing Content

An app can store each piece of content by itself, because all ``CodableContent`` can be encoded. Decode it again with
the ``ContentCollection/type`` of the collection that it came from:

```swift
for collection in Container.collections {
    for content in collection.content(of: container) {
        let data = try JSONEncoder().encode(content)
        // Store the data by collection.entity and content.uid.
    }
}

// Later, with the data of content from the same collection.
let content = try JSONDecoder().decode(collection.type, from: data)
```

Encoded content is complete, even when it was a copy, so decoding it needs no configuration.

The text of a ``Book`` or an ``Adventure`` isn't encoded with it, so store its `entries` apart from it.

## Finding Versions

Some content is printed once with several versions, such as the Magic Initiate feat for each spell list. A container
decodes each version as complete content of its own, right after the content that it is a version of. Versions can be
loaded, stored and copied like anything else.

The `versions` property of the content holds the identity of each, and the `versionOf` property of a version leads back:

```swift
let allFeats = feats.flatMap(\.feats)
for feat in allFeats where feat.versionOf == nil {
    let versions = allFeats.filter { $0.versionOf == feat.uid }
    // List the feat, with its versions beneath it.
}
```

Encoding content also encodes these, along with the `copyOf` property of a copy, so an app can store the content it has
loaded and decode it again without losing them.

A ``CharacterClass``, ``Creature``, ``Feat``, ``LegendaryGroup``, ``Species`` and ``Subclass`` can all have versions.
Three containers need more care:

- The versions of a ``Subclass`` in ``Classes`` are found by its ``Subclass/identifier``, because its name and source may
  be those of another subclass too.
- The versions in ``LegendaryGroups`` apply templates, so the configuration has to hold those of
  ``CreatureTemplates/legendaryGroupTemplates``.
- The versions of a ``Subspecies`` change the traits of its species too, so each is a ``Species``. They are at the end
  of ``Taxonomy/species``, with the ``Subspecies/identifier`` of the subspecies in ``Species/subspecies``. Find them by
  that rather than by ``Species/versionOf``, because the name and source of a subspecies may be those of another, or of
  its species, as for the dragonborn.

```swift
let configuration = CopyDecodingConfiguration<LegendaryGroup>(
    templates: templates.legendaryGroupTemplates.reduce(into: [:]) { $0[$1.uid] = $1 },
    editions: editions,
)
let legendaryGroups = try loadResolvingCopies(LegendaryGroups.self, configuration: configuration)
```

## Handling Variants

Two things are called variants, and neither is a version by itself.

### Variants of Creatures

A ``Creature/Variant`` is a box beneath the stat block of a creature, which describes another way to use it. The
variants of a creature are part of it, in ``Creature/variants``. When a variant changes the stat block enough to give a
second one, ``Bestiary`` decodes that as another of the ``Creature/versions``:

```swift
for creature in bestiary.creatures where !creature.variants.isEmpty {
    // Text to show beneath the stat block.
    let entries = creature.variants.map(\.entry)

    // Stat blocks made by the creature's versions and variants.
    let versions = bestiary.creatures.filter { $0.versionOf == creature.uid }
}
```

### Magic Variants

A ``MagicVariant`` is magic that many mundane items can have, such as that of a +1 weapon. The data doesn't list each
item with the magic, so make them from the mundane ones in ``BaseItems``:

```swift
let baseItems = try load(BaseItems.self).flatMap(\.items)
let magicItems = try loadResolvingCopies(
    MagicVariants.self,
    configuration: MagicVariants.emptyConfiguration(editions: editions),
).flatMap { $0.items(from: baseItems) }
// Includes "+1 Longsword", "+1 Shortsword", and so on.
```

``MagicVariants/items(from:)`` also puts each item in the ``MagicVariants/lootTables`` that name it. To make one item,
use ``MagicVariant/item(from:)``, which returns `nil` when the item can't have the magic. The variant alone doesn't know
those tables, so the item isn't in them. ``MagicVariant/item`` is the magic as an item of its own, as the books list it.

The ``Item/magicVariant`` property of each item that is made holds the identity of its variant, and is `nil` for an item
that a source prints. The ``Item/Classification/baseItem`` holds that of the mundane item, so an app that stores the
items it makes can find those to remove along with either. Encoding an item also encodes both.

## Combining Species

A ``Subspecies`` holds only what it adds to its species, so ``Taxonomy`` keeps the two apart. Combine them with
``Species/merging(_:)`` for the complete traits of a character:

```swift
let taxonomies = try loadResolvingCopies(
    Taxonomy.self,
    configuration: Taxonomy.emptyConfiguration(editions: editions),
)
for taxonomy in taxonomies {
    for subspecies in taxonomy.subspecies {
        guard let species = taxonomy.species.first(where: { $0.uid == subspecies.species }) else { continue }
        let combined = species.merging(subspecies)
        // For the High subspecies of Elf, the name is "Elf (High)".
    }
}
```

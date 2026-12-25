# Parsing Containers

Find the data files of a container, decode them, and handle copies, versions, and variants of the content inside.

## Overview

The 5etools data is a directory of files, each of which decodes to a container such as ``Bestiary`` or ``Feats``. A
container that conforms to ``ContentContainer`` says where its files are found, and what kinds of content they hold, so
that the same code can load any of them. Loading one takes up to four steps:

1. Find the files from the ``ContentContainer/location`` of the container.
2. Decode each file, supplying any content from other files that it copies.
3. Read the content from each of the ``ContentContainer/collections``.
4. Make the content that comes from combining two others, such as a +1 Longsword.

The examples use a decoder, and the URL of the root of the 5etools source archive:

```swift
let decoder = JSONDecoder()
let sourceURL = URL(filePath: "5etools-src", directoryHint: .isDirectory)
```

``Homebrew`` holds content of many kinds that is published together, and isn't found at a fixed place in the data, so
doesn't conform. Nor do ``Adventures``, ``Books`` and ``SpellSources``, which hold no ``PublishedContent``.

## Finding Files

A ``ContentLocation`` is either a single file shared by every source, or an ``Index`` that lists a file for each of
them. This function returns the files for both:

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
```

To load only some sources from an index, look them up by the keys of ``Index/entries`` instead.

## Decoding a Container

With the files found, any container that is also `Decodable` can be loaded in the same way:

```swift
func load<Container: ContentContainer & Decodable>(_: Container.Type) throws -> [Container] {
    try fileURLs(at: Container.location).map { url in
        try decoder.decode(Container.self, from: Data(contentsOf: url))
    }
}

let vehicles = try load(Vehicles.self)
```

### Reading the Content

Each ``ContentCollection`` pairs a property of the container with the kind of content in it. Use them to handle content
without knowing which properties a container has, such as to index it by kind and identity:

```swift
var library: [Entity: [UID: any PublishedContent]] = [:]

func add<Container: ContentContainer>(_ container: Container) {
    for collection in Container.collections {
        for content in collection.content(of: container) {
            library[collection.entity, default: [:]][content.uid] = content
        }
    }
}
```

Use the ``ContentCollection/entity`` of the collection, rather than that of the content, because it may be more
specific. The groups of items in ``Items/group`` are each an ``Item``, but their collection says that they are
`.itemGroup`.

When the type of the container is known, its properties are simpler, and keep the type of the content:

```swift
for vehicles in try load(Vehicles.self) {
    for vehicle in vehicles.vehicle {
        // ...
    }
}
```

## Resolving Copies

The books often describe content by how it differs from something else, and so does the data. Content like this is a
``Copy`` of its parent. Decoding resolves it: the copy takes what it leaves out from the parent, and makes its changes,
so that it is as complete as any other content. Its `copyOf` property holds the identity of the parent.

The parent may be in the same file or in another, and a decoder sees only one file at a time. There are two ways to
decode a container with copies:

- Without a configuration, as in `load(_:)` above, copies with a parent in the same file are resolved, and any others
  are left out.
- With a configuration that holds parents from other files, every copy is resolved, or decoding throws an
  ``UnresolvedCopiesError`` that lists the parents that are missing.

> Important: Decoding without a configuration doesn't report the copies it leaves out. Use one whenever the content has
> to be complete.

These containers have copies:

| Container | Configuration |
| --- | --- |
| ``Backgrounds`` | ``CopyDecodingConfiguration`` of ``Background`` |
| ``Bestiary`` | ``CopyDecodingConfiguration`` of ``Creature`` |
| ``Feats`` | ``CopyDecodingConfiguration`` of ``Feat`` |
| ``Homebrew`` | ``Homebrew/DecodingConfiguration``, for creatures and spells |
| ``Items`` | ``Items/DecodingConfiguration``, for items and groups of items |
| ``LegendaryGroups`` | ``CopyDecodingConfiguration`` of ``LegendaryGroup`` |
| ``MagicVariants`` | ``CopyDecodingConfiguration`` of ``MagicVariant`` |
| ``Spells`` | ``CopyDecodingConfiguration`` of ``Spell`` |
| ``Taxonomy`` | ``Taxonomy/DecodingConfiguration``, for species and subspecies |

### Copies in One File

A container with a single file usually has every parent it needs. Decode it with an empty configuration, which throws an
error rather than leaving anything out:

```swift
let featsData = try Data(contentsOf: fileURLs(at: Feats.location)[0])
let feats = try decoder.decode(Feats.self, from: featsData, configuration: CopyDecodingConfiguration())
```

### Copies Across Files

A creature may be a copy of one from another book. It may also apply templates from ``CreatureTemplates``, such as the
one that makes a creature a skeleton, which the configuration holds as well:

```swift
let templatesData = try Data(contentsOf: fileURLs(at: CreatureTemplates.location)[0])
let templates = try decoder.decode(CreatureTemplates.self, from: templatesData)

var configuration = CopyDecodingConfiguration<Creature>(
    templates: templates.template.reduce(into: [:]) { $0[$1.uid] = $1 },
)
```

To load every bestiary, add the creatures of each to the configuration as it decodes, and try those that needed more
again once the rest are done:

```swift
var bestiaries: [Bestiary] = []
var pending = try fileURLs(at: Bestiary.location)
while !pending.isEmpty {
    var unresolved: [URL] = []
    var unresolvedError: UnresolvedCopiesError?
    for url in pending {
        do {
            let bestiary = try decoder.decode(
                Bestiary.self,
                from: Data(contentsOf: url),
                configuration: configuration,
            )
            for creature in bestiary.creature {
                configuration.parents[creature.uid] = creature
            }
            bestiaries.append(bestiary)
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
```

To load a single bestiary, use the error to find the others that it needs. ``UnresolvedCopiesError/parents`` holds
the identity of every missing parent by kind, and the ``UID/source`` of each is a key of the index:

```swift
do {
    bestiary = try decoder.decode(Bestiary.self, from: bestiaryData, configuration: configuration)
} catch let error as UnresolvedCopiesError {
    let sources = Set(error.parents[.creature, default: []].map(\.source))
    // Decode the bestiaries of the sources, add their creatures to the parents, and try again.
}
```

Those bestiaries may hold copies too, so decode them in the same way.

## Finding Versions

Some content is printed once with several versions, such as the Magic Initiate feat for each spell list. A container
decodes each version as complete content of its own, right after the content that it is a version of. Versions can be
loaded, stored and copied like anything else.

The `versions` property of the content holds the identity of each, and the `versionOf` property of a version leads back:

```swift
for feat in feats.feat where feat.versionOf == nil {
    let versions = feats.feat.filter { $0.versionOf == feat.uid }
    // List the feat, with its versions beneath it.
}
```

A ``Creature``, ``Feat``, ``LegendaryGroup`` and ``Species`` can all have versions. Two containers need more care:

- The versions in ``LegendaryGroups`` apply templates, so are left out unless the configuration holds those of
  ``CreatureTemplates/legendaryGroupTemplate``.
- The versions of a ``Subspecies`` change the traits of its species too, so each is a ``Species``. They are at the end
  of ``Taxonomy/species``, with the identity of the subspecies in ``Species/versionOf``. A subspecies without a name of
  its own, such as that of the dragonborn, has the same identity as its species.

```swift
let configuration = CopyDecodingConfiguration<LegendaryGroup>(
    templates: templates.legendaryGroupTemplate.reduce(into: [:]) { $0[$1.uid] = $1 },
)
let legendaryGroupsData = try Data(contentsOf: fileURLs(at: LegendaryGroups.location)[0])
let legendaryGroups = try decoder.decode(
    LegendaryGroups.self,
    from: legendaryGroupsData,
    configuration: configuration,
)
```

## Handling Variants

Two things are called variants, and neither is a version by itself.

### Variants of Creatures

A ``Creature/Variant`` is a box beneath the stat block of a creature, which describes another way to use it. The
variants of a creature are part of it, in ``Creature/variants``. When a variant changes the stat block enough to give a
second one, ``Bestiary`` decodes that as another of the ``Creature/versions``:

```swift
for creature in bestiary.creature where !creature.variants.isEmpty {
    // Text to show beneath the stat block.
    let entries = creature.variants.map(\.entry)

    // Stat blocks made by the creature's versions and variants.
    let versions = bestiary.creature.filter { $0.versionOf == creature.uid }
}
```

### Magic Variants

A ``MagicVariant`` is magic that many mundane items can have, such as that of a +1 weapon. The data doesn't list each
item with the magic, so make them from the mundane ones in ``BaseItems``:

```swift
let baseItems = try load(BaseItems.self).flatMap(\.item)
let variants = try load(MagicVariants.self).flatMap(\.variant)

let magicItems = variants.flatMap { variant in
    baseItems.compactMap { variant.item(from: $0) }
}
// Includes "+1 Longsword", "+1 Shortsword", and so on.
```

``MagicVariant/item(from:)`` returns `nil` when an item can't have the magic. ``MagicVariant/item`` is the magic as an
item of its own, as the books list it.

## Combining Species

A ``Subspecies`` holds only what it adds to its species, so ``Taxonomy`` keeps the two apart. Combine them with
``Species/merging(_:)`` for the complete traits of a character:

```swift
for taxonomy in try load(Taxonomy.self) {
    for subspecies in taxonomy.subspecies {
        guard let species = taxonomy.species.first(where: { $0.uid == subspecies.species }) else { continue }
        let combined = species.merging(subspecies)
        // For the High subspecies of Elf, the name is "Elf (High)".
    }
}
```

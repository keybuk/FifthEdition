# Lore and Images

Find the lore and images of a creature, spell, or other content, and show them beside its rules.

## Overview

A stat block says what a creature can do, and little about why. The rest is ``Fluff``: the lore about some content, and
images of it. Content doesn't need its fluff to be used, and there is a lot of it, so the two are kept apart. An app can
load the fluff later than the content, or not at all.

Content that may have fluff is ``FluffProviding``. It says whether there is any, and how to find it:

```swift
for creature in bestiary.creatures {
    if creature.hasFluff {
        // There is lore about the creature.
    }
    if creature.hasFluffImages {
        // There are images of the creature.
    }
}
```

## Loading Fluff

Fluff is in the same container as the content it is about, such as ``Bestiary/fluff`` for ``Bestiary/creatures``, but
it usually comes from other files. The container lists it among its ``ContentContainer/collections``, each with the
``ContentCollection/location`` of its files, so loading every file of a container loads the fluff too. See
<doc:Parsing> for how.

A file of fluff has none of the content, and a file of content has none of the fluff, so put those of every file
together. Fluff is found by its ``Fluff/identifier``:

```swift
let bestiaries = try loadResolvingCopies(Bestiary.self, configuration: configuration)
let fluff: [FluffIdentifier: Fluff<Creature>] = bestiaries.flatMap(\.fluff).reduce(into: [:]) {
    $0[$1.identifier] = $1
}
```

To leave fluff out, skip the collection whose ``ContentCollection/entity`` is the ``FluffProviding/fluffEntity`` of the
content, such as `.creatureFluff`. The fluff of ``Classes`` is the exception. Some subclasses refer to it from inside
their own files, so those don't decode without it.

## Finding the Fluff of Content

Look up the fluff of any content with ``FluffProviding/fluff(from:)``, which returns `nil` when there is none:

```swift
let creatures = bestiaries.flatMap(\.creatures)
guard let goblin = creatures.first(where: { $0.uid == "Goblin|MM" }),
      let goblinFluff = goblin.fluff(from: fluff)
else { return }

// Show goblinFluff.entries and goblinFluff.images.
```

Most fluff has the name and source of its content, but not all. A version of some content may have no fluff of its own,
and is described by that of the content it is a version of. An item made from a ``MagicVariant`` is described by the
fluff of the variant. The method looks for each of the ``FluffProviding/fluffIdentifiers`` in turn, so that the fluff
made for the content is found first.

An app that stores its content can do the same with a query. Store fluff by the ``FluffIdentifier/string`` of its
identifier, and fetch it with those of the content. Identifiers are equal whatever the case of their names, but strings
aren't, so change the case of both:

```swift
for identifier in goblin.fluffIdentifiers {
    let key = identifier.string.lowercased()
    // Fetch the fluff stored with the key, and stop at the first.
}
```

The name and source aren't enough to identify a ``Subclass``, because two classes may each have one with the same name
in the same book. The ``FluffIdentifier/parent`` of its identifier is its class.

## Showing Lore

The ``Fluff/entries`` may start with a heading that only repeats the name of the content. Use
``Fluff/printedEntries(for:)`` to leave that out, as the content has a heading of its own:

```swift
let entries = goblinFluff.printedEntries(for: goblin)
```

Show them as any other ``Entry``. See <doc:Formatting#Formatting-Entries> for how to format them as text.

## Showing Images

Each of the ``Fluff/images`` is an ``Entry/Image``. Those of the books are at a path in the 5etools image archive, which
isn't part of the source archive. Most of those in homebrew are at a URL instead:

```swift
for image in goblinFluff.images {
    switch image.href {
    case let .path(path):
        // Show the image at the path in the image archive.
    case let .url(url):
        // Show the image at the URL.
    }
}
```

## Copies of Fluff

Fluff can be a ``Copy`` of other fluff, in the same way as the content it is about. Each kind of Eldritch Cannon
has the images of the cannon itself, for example. It is resolved while decoding, so the copy is complete, and its
``Fluff/copyOf`` property holds the identifier of the other.

When the parent of a copy is missing, ``UnresolvedCopiesError`` lists it by the kind of the fluff, such as
`.creatureFluff`. See <doc:Parsing#Resolving-Copies> for how to supply it.

# Hacking

- Format files using <https://github.com/nicklockwood/SwiftFormat>.
- If using Xcode, install the Source Editor Extension to add "Editor → SwiftFormat → Format File".

## Schema

Parses and generates data conforming to the 5etools schema <https://github.com/TheGiddyLimit/5etools-utils/> 0.17.46, up to the following versions:

 * `schema-template/actions.json`: 1.2.9
 * `schema-template/adventure/adventure.json`: 1.3.0
 * `schema-template/adventures.json`: 1.10.38
 * `schema-template/backgrounds.json`: 1.3.15
 * `schema-template/bastions.json`: 1.0.4
 * `schema-template/bestiary/bestiary.json`: 1.21.69
 * `schema-template/bestiary/fluff-bestiary.json`: 2.0.0
 * `schema-template/bestiary/fluff-index.json`: 1.0.0
 * `schema-template/bestiary/index.json`: 1.0.0
 * `schema-template/bestiary/legendarygroups.json`: 1.2.4
 * `schema-template/bestiary/template.json`: 2.0.2
 * `schema-template/book/book.json`: 1.3.0
 * `schema-template/books.json`: 1.2.21
 * `schema-template/charcreationoptions.json`: 1.3.1
 * `schema-template/class/class.json`: 2.13.5
 * `schema-template/class/fluff-class.json`: 1.0.2
 * `schema-template/class/fluff-index.json`: 1.0.0
 * `schema-template/class/index.json`: 1.0.0
 * `schema-template/conditionsdiseases.json`: 1.2.13
 * `schema-template/corpus-shared.json`: 1.0.5
 * `schema-template/cultsboons.json`: 1.4.0
 * `schema-template/decks.json`: 1.1.0
 * `schema-template/deities.json`: 1.2.14
 * `schema-template/encounters.json`: 1.3.4
 * `schema-template/entry.json`: 1.12.3
 * `schema-template/feats.json`: 1.7.15
 * `schema-template/fluff-backgrounds.json`: 1.3.0
 * `schema-template/fluff-bastions.json`: 1.0.0
 * `schema-template/fluff-charcreationoptions.json`: 1.1.0
 * `schema-template/fluff-conditionsdiseases.json`: 1.3.0
 * `schema-template/fluff-feats.json`: 1.0.0
 * `schema-template/fluff-items.json`: 1.2.0
 * `schema-template/fluff-languages.json`: 1.2.0
 * `schema-template/fluff-objects.json`: 1.0.0
 * `schema-template/fluff-optionalfeatures.json`: 1.0.0
 * `schema-template/fluff-races.json`: 2.4.0
 * `schema-template/fluff-recipes.json`: 1.2.0
 * `schema-template/fluff-rewards.json`: 1.1.1
 * `schema-template/fluff-trapshazards.json`: 1.0.0
 * `schema-template/fluff-vehicles.json`: 1.4.0
 * `schema-template/homebrew.json`: 1.12.0
 * `schema-template/items-base.json`: 1.7.0
 * `schema-template/items.json`: 1.14.30
 * `schema-template/languages.json`: 1.2.0
 * `schema-template/loot.json`: 1.4.3
 * `schema-template/magicvariants.json`: 1.9.21
 * `schema-template/names.json`: 1.3.2
 * `schema-template/objects.json`: 1.4.0
 * `schema-template/optionalfeatures.json`: 1.12.12
 * `schema-template/psionics.json`: 1.3.0
 * `schema-template/recipes.json`: 1.5.12
 * `schema-template/rewards.json`: 1.4.0
 * `schema-template/senses.json`: 1.1.0
 * `schema-template/skills.json`: 1.1.0
 * `schema-template/spells/fluff-index.json`: 1.0.0
 * `schema-template/spells/fluff-spells.json`: 1.0.0
 * `schema-template/spells/index.json`: 1.0.0
 * `schema-template/spells/sources.json`: 1.0.2
 * `schema-template/spells/spells.json`: 1.9.29
 * `schema-template/tables.json`: 1.2.0
 * `schema-template/trapshazards.json`: 1.5.0
 * `schema-template/util.json`: 1.19.11
 * `schema-template/util-additionalspells.json`: 1.0.6
 * `schema-template/util-copy.json`: 1.1.5
 * `schema-template/util-edition.json`: 1.0.1
 * `schema-template/util-time.json`: 1.0.5
 * `schema-template/util-token.json`: 1.0.3
 * `schema-template/variantrules.json`: 1.2.0
 * `schema-template/vehicles.json`: 1.10.2

## Data tests

`DataTests` decodes the adventures and books, with the text of each, and the bestiary, creature template, spell and renderer demo files from a 5etools source checkout, and parses the inline markup of every string in the renderer demo. The tests are skipped unless `FIFTHEDITION_DATA` points to one:

```sh
FIFTHEDITION_DATA=/path/to/5etools-src swift test --filter DataTests
```

As well as decoding each file, the tests check that every top-level key of each adventure, book, creature and spell in the data has a coding key, since decoding silently ignores keys it doesn't know. Keys of nested objects are not checked, and nor is anything inside an `Entry`.

`HomebrewDataTests` decodes every file of the [homebrew repository](https://github.com/TheGiddyLimit/homebrew) with the content of the books, and checks its keys in the same way. It lists the files that are known to fail, and why. It needs `FIFTHEDITION_HOMEBREW` to point to a checkout of that repository, besides `FIFTHEDITION_DATA`.

They also check that the source of every piece of content has a name. When a new source is neither a book nor an adventure, add its name and date from `js/parser.js` to `UnlistedSources`.

CI decodes the 5etools release pinned in `.github/5etools-version`; bump it alongside the schema versions above. The weekly "5etools Data" workflow decodes the latest upstream data, and can be run by hand against any ref.

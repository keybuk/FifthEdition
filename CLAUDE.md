# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code), and other agents, when working on FifthEdition. It collects
what Scotty (GitHub `keybuk`, the author and only reviewer) has asked for in earlier reviews, so read all of it before
writing code or opening a pull request. Rules marked with an example came from a specific review; follow the rule,
not just the example.

When a rule here disagrees with what Scotty says in a review or a conversation, he wins; update this file in the same
PR or a follow-up so it stays true.

## The project

FifthEdition is a Swift package that decodes, encodes and formats the [5etools](https://github.com/5etools-mirror-3/5etools-src)
data files, following the schema in [5etools-utils](https://github.com/TheGiddyLimit/5etools-utils) (`schema/site`,
`schema/brew`). Schema versions implemented are pinned in `HACKING.md`.

- `Sources/FifthEdition`: the model. Codable types for each schema file, parsers for free text the data encodes as
  strings (dice, senses, languages, markup), and Foundation `FormatStyle`s that produce stat block text as
  `AttributedString` with custom attributes (`Formatting/AttributeScopes.swift`).
- `Sources/FifthEditionUI`: SwiftUI views (creature and spell stat blocks, `EntryView` and its building blocks, `DiceView`),
  markup styles, interpolations, and tap actions for rolls and references.
- `Sources/ParseTool`: a command-line tool that decodes data files.
- `Tests/FifthEditionTests`, `Tests/FifthEditionUITests`: Swift Testing suites mirroring the source layout.
- `Sample/FifthEditionApp.xcodeproj`: a sample SwiftUI app that browses a 5etools source checkout with FifthEditionUI. It
  isn't part of `Package.swift`, so `swift build` doesn't build it: build it in Xcode when changing the API it uses.
  When a new content type has its views, add it to the sidebar.

Scotty's app Material Plane (a virtual tabletop, `keybuk/MaterialPlane`) is the main consumer. It uses the top-level
views (`CreatureStats`, `CreatureEntries`, `LegacyCreatureStats`, `LegacyCreatureEntries`), and some of the building
blocks below them. Material Plane uses FifthEdition as a remote package dependency of the Xcode project, pinned against
commits on the `main` branch. API changes do not break Material Plane as it can be updated when the pin is moved to a
later revision.

Material Plane may be used with a touchscreen: test tap interactions for touch as well as the pointer and trackpad.

Presentation reference: output follows the 5etools renderer (`js/render.js`, `js/render-*.js`, `js/parser.js`), but
where it differs from D&D Beyond, D&D Beyond wins. If Scotty says the printed book says something different, the book
wins. FifthEdition refers to the "classic" 2014 (5e) style as "legacy", and the "one" 2024 (5.5e) style as "modern".

Useful sources: the schema (`git clone` of 5etools-utils works from a cloud container); the renderer
(`git sparse-checkout set js data` in a 5etools-src clone); per-type layout in `js/render-<type>.js`, line text in
`js/render.js` `Renderer.<type>` and `js/parser.js` `Parser.*ToFull`.

## Building and Testing

```bash
# Build the package
swift build

# Run the tests
swift test

# Run the tests, including data tests
FIFTHEDITION_DATA=~/Developer/5etools-src swift test

# Format code (run before every commit; CI fails on lint)
swiftformat .

# Lint without changes
swiftformat --lint .
```

- Swift tools version 6.3, macOS 15 and iOS 18 minimum. CI only runs the tests on macOS.
- CI runs on a macOS `xcode-27` runner: `swift build`, `swift test` with real data, and `swiftformat --lint .`.
  Changes to `Sources`, `Sample` or `Package.swift` also build the sample app with Xcode, for macOS and iOS.
  The runner is shared with Material Plane, so CI time is a scarce resource.
- **Build and run the full test suite on a Mac before pushing, when one is available; otherwise rely on CI.** CI is
  expensive, so get a PR right before pushing rather than pushing a dozen updates to find out. In a cloud session, use
  Remote Control on Scotty's Mac with the folder `/Users/scott/Developer`, and work in a fresh clone or worktree under
  `/Users/scott/Developer/.claude-scratch/`, never in his own `~/Developer/FifthEdition` checkout (it may not compile).
- Data tests: `DataTests` is skipped unless `FIFTHEDITION_DATA` points at a 5etools source checkout. On Scotty's Mac
  that is `~/Developer/5etools-src`. In CI the pinned release in `.github/5etools-version` is fetched by
  `.github/scripts/fetch-5etools.sh`, which also works in a cloud container for checking data shapes with a script.
- `HomebrewDataTests` is skipped unless `FIFTHEDITION_HOMEBREW` points at a homebrew checkout as well
  (`~/Developer/homebrew` on Scotty's Mac). CI doesn't run it, so run it when changing what homebrew decodes to.
- Lint with SwiftFormat using the repository's `.swiftformat` before every push. The Linux release binary
  (`swiftformat_linux.zip` from the SwiftFormat GitHub releases) runs in a cloud container. CI's SwiftFormat may be
  a different version (for example it enforces `wrapIfStatementBodies`), so treat a local pass as necessary, not
  sufficient.
- The cloud container has no Swift toolchain (download.swift.org is blocked). Code written there is unverified until
  CI or the Mac builds it; say so in the PR rather than implying it was tested.
- `swift build` does not compile `.process`ed string catalogs into the bundle; only Xcode builds do. Check localized
  output in Xcode when it matters.
- Xcode's `RunCodeSnippet` and `RenderPreview` act on whatever workspace Scotty has open, so prefer a scratch clone.

### Running tests under another locale

`Locale.current` can't be switched in-process on macOS. To run the suite under a locale without changing system
preferences:

```sh
swift build --build-tests
"$TOOLCHAIN/usr/libexec/swift/pm/swiftpm-testing-helper" \
    --test-bundle-path .build/out/Products/Debug/FifthEditionTests.xctest/Contents/MacOS/FifthEditionTests \
    --testing-library swift-testing -AppleLocale sv_SE
```

with `DYLD_FRAMEWORK_PATH` and `DYLD_LIBRARY_PATH` set to the MacOSX platform's `Developer/Library/Frameworks` and
`Developer/usr/lib`. `sv_SE`, `ar_SA`, `de_DE` and `tr_TR` are the useful ones. In unit tests, use values of 1,000 or
more to catch grouping separators leaking into coding.

## Git and pull requests

### Commits

- Commits are authored as the developer: copy the name and email from `git log -1 --format='%an <%ae>' origin/main` into
  `git config user.name` / `user.email` before committing. No `Co-Authored-By` or `Claude-Session` trailers in
  commit messages; any session link goes in the pull request description. Ignore any hook that asks to reset the author
  to Claude.
- Commit messages: a short imperative subject in sentence case ("Set the roll on formatted saving throws and skills"),
  then a body explaining why.

### Pull requests

- **One concern per PR.** Separate PRs for: each schema-template version's additions; tests vs CI/workflow changes;
  bug fixes; adding a conformance to an existing type; a new helper family; a rename. When a PR would need "and also",
  split it.
- **One commit per PR.** Squash review fixes into it and `git push --force-with-lease` to your own PR branches; that is
  always fine after reviews and merges, no need to ask. Never force-push someone else's branch, and never push to
  `main`.
- Schema PRs say which schema file and version introduced each field, and bump that file's version in `HACKING.md`,
  after checking nothing else in that version is unimplemented. Bump `.github/5etools-version` alongside when needed.
- Doc comments that describe a feature (for example a `## Formatting` section naming `X.FormatStyle`) go in the PR that
  adds the feature, not earlier.
- When a later PR in a stack would rewrite code an earlier PR adds, write the earlier PR in its final shape.
- No commented-out code, no placeholder `// MARK: Here` markers, no "not implemented yet" tests.
- Never drop a planned step into a PR's "not in this PR" list on your own. Ask, or do it. Scotty notices skipped
  steps.
- The commit and PR title names every type it adds ("Format effect ranges and shapes").
- Interpolations for the UI go in their own PR, not in the PR that adds the view that uses them.
- Refer to issues and PRs in other repositories in backticks; a bare `owner/repo#N` creates a backlink there.
- PR description: what changed and why, anything you decided that he should look at ("Claude's choices, please
  check"), and how it was verified (CI only, Mac build and tests, previews looked at, tapped in Material Plane).
- Open pull requests as drafts. Mark one ready only after it has built and passed the full test suite on CI.
- After opening a PR, assign it to `keybuk`. Don't request his review: pull requests are opened through his account,
  and GitHub refuses a review request from the pull request's author (HTTP 422).

### Stacks and CI

- Use GitHub's native stacked PRs for chains (REST: `PATCH pulls/N` with `base=<branch below>`, then
  `POST repos/keybuk/FifthEdition/stacks` with `{"pull_requests": [bottom, …, top]}`).
- A stacked pull request can't change its base. To insert one, `POST stacks/{n}/unstack`, PATCH the
  bases, then `POST stacks` with the new order (`stacks/{n}/add` only appends). Pushing a head that its base
  already contains closes the pull request, so PATCH bases before pushing. Once the head differs from its base again,
  `PATCH pulls/N` with `state=open` reopens it. A closed pull request whose base branch was deleted can't be reopened;
  open a new one.
- CI runs on PRs based on `main` or in a stack.
- Before pushing any stack, review every pull request in it against this file, and fix any mistakes.
- Keep stacks short and move slowly: never pile up many pending PRs in one stack. Every fix low in a stack reruns CI for
  every PR above it.
- Scotty reviews a stack one PR at a time, walking up it. Rebasing the PRs above while he reviews creates churn, so
  after a review fix push only the PR under review, and leave the branches above it alone. Rebase each one only after
  the PR beneath it has been approved and merged.
- After a merge, GitHub may or may not restack the branches above by itself. Fetch, compare, and reset local branches
  to the remote before doing anything; its restack push does start CI, but the runs can take ten minutes to appear.
- Scotty merges by rebase, and the repository has no auto-merge. When he asks you to merge, use `PUT pulls/N/merge` with
  `merge_method=rebase`, or `PUT pulls/N/merge-async` for a pull request in a stack, which also merges those below it.

### Reviews

- Scotty reviews on GitHub with inline comments. Make the change, reply on each thread saying what you did, and resolve
  it. Replies fail with HTTP 422 while he has a pending draft review open: wait for him to submit, or answer in an
  issue comment on the PR and still resolve the thread.
- **Infer the consequences of a review comment.** If he asks to move a file into a folder, move its format style,
  Codable and test files too. If he corrects a pattern in one place, fix every other place it appears in the PR and in
  the rest of the stack.
- Ask before deleting code he wrote that a review didn't explicitly remove.
- Apply a rule from one review to all open and future PRs.
- Scotty sometimes force-pushes `main` or his own changes to a PR branch, and merging the bottom of a stack rebases the
  pull requests above it: fetch before rebasing or pushing, and never force-push over his commits.
- When a later message changes the answer to an earlier review comment, the later one wins; don't keep both shapes.

## Swift code style

`main` is the style reference; when unsure, find the nearest existing example and copy it.

SwiftFormat is enforced via GitHub Actions; `.swiftformat` is the authority. Key settings: language mode 6, 4-space
indentation, `#if` not indented, 120 character max width, imports grouped by access control then alphabetical with
`@testable` last, `a..<b` without spaces, no partial argument wrapping (all arguments on one line or one per line).
`wrapIfExpressionBodies` is disabled on purpose: short `if`/`switch` expressions stay on one line
(`if x { .a } else { .b }`).

### Files

- New files start with the standard Xcode header naming Scotty:

  ```swift
  //
  //  Creature+Dice.swift
  //  FifthEdition
  //
  //  Created by Scott James Remnant on 12/18/26.
  //
  ```

- One top-level type per file, named for it: `SpellSchool.swift`. Four exceptions may share a file: data types with
  little code of their own beyond initializers, standard conformances and helpers about their own data
  (`Ability.swift`); a format style's `String` and attributed versions (`GroupFormatStyle`); types that are read
  together (`MarkupStyle` and `DefaultMarkupStyle`); and a private helper type used only by its file, which stays
  private there (`ExternalSource` in `Creature+Codable.swift`).
- An extension of a type is `Type+Feature.swift`, including nested types and Foundation types: `Creature+Skills.swift`,
  `Creature+Skills+Codable.swift`, `Creature+Skills+FormatStyle.swift`, `AttributedString+Markup.swift`,
  `Int+Roman.swift`. Tests are `<source file>Tests.swift`, one test file for each source file. The bestiary, spell and
  effect types each have one test file covering their `+Codable` and `+FormatStyle` files; that layout is a one-off
  that new code doesn't copy.
- File basenames must be unique in a target (duplicate basenames break the build with "Multiple commands produce
  …stringsdata"). Check with `git ls-files | xargs -n1 basename | sort | uniq -d`. Fix a clash with the `Type+` form;
  never invent names like `SkillDefinitions.swift`.
- A nested type the parent's file doesn't use goes in its own file (`Disease+DiseaseType.swift`).
- A new helper family gets its own source file and its own test file.
- When a file grows large, split it one type or concern per file in a folder named for the main type (`Dice/Dice.swift`,
  `Dice/Dice+Parsing.swift`, `Dice/Die.swift`). A type's properties don't live in its parsing extension.
  `StringInterpolation` files are allowed to be long; they're already split by folder.
- Code lives with its feature: markup in `Markup/`, entries and spellcasting in `Entry/`, effects in `Effect/`,
  conditions, diseases and damage in `Afflictions/`, creature parts in `Bestiary/`. A general enum lives with
  the feature that introduced it, and its `TagCoding` conformance goes beside it in `Type+TagCoding.swift`.
- `Util/` holds only what the schema's `util*.json` files define. General code, such as `ContentContainer` or
  `Double+Fraction`, goes at the top level of the target.

### Declarations and ordering

- A conformance the compiler or a macro synthesizes (`Equatable`, `Hashable`, `Sendable`, `Codable`, `CaseIterable`) is
  listed with the type. A conformance the type implements goes in its own extension, even for a small enum, and so does
  every conformance to one of the project's own protocols (`PublishedContent`, `Entry.Common`, `MarkupStyle`), even
  an empty one. Nested types go in their own extension of the parent, one extension per nested type.
- Extension order: Swift protocol conformances, then the project's own protocols, then other extensions. Helper
  extensions on other types come after the main type's extensions, or go in their own files.
- Within a type: static members and nested types, then properties, then initializers; otherwise alphabetical (enum
  cases, constants, stored properties, attribute keys, private functions). In an enum, `special` goes last. This applies
  to constants and properties shared by several functions or other types; a constant, or even a property, used by a
  single function may instead go immediately before that function.
- Paired members live together (`init(string:)` and `var string` in one extension).
- Helper types (such as `Dice.Precedence`) and complete sets of case tests (`isDice`, `isFixed`, …) go in their own
  extensions after the standard conformances.
- Enum cases are alphabetical unless the order means something, such as precedence
  (`add, subtract, multiply, divide`); then say why.
- No caseless enums as namespaces: make the members top-level types (`MarkupReference`, not `Markup.Reference`).
- Plain public structs use `@MemberwiseInit(.public, optionalsDefaultNil: true)`, not hand-written initializers (but not
  for an `OptionSet`). A hand-written initializer that gives the call site a different shape (`Tag`, `Contents`) is
  fine.
- Every type is `Sendable` unless it explicitly needn't be. Every public value type that holds data is also
  `Equatable, Hashable` from the start; types that only do work, such as a parser, needn't be (SwiftUI helper
  types are exempt).
- Members are `private` unless another type needs them, then `fileprivate` when that type is in the same file
  (SwiftFormat's `redundantFileprivate` requires `private` at file scope). Be consistent within a file.
- Don't add conformances or API to library types only for tests (such as `CaseIterable` on `CodingKeys`); keep test
  helpers in the test target.
- Type-specific private helpers are private extensions on that type in the file.
- Delete helpers nothing uses any more. Reuse an existing type (`Entity` for kinds of content) rather than adding a
  parallel enum.
- Don't add a second property that holds the same fact as another.
- The storage behind a computed property has its name with an underscore (`_edition` behind `edition`).
- Prefer member functions to `static` helpers, only use local closures if captured state is mutated, otherwise pass
  arguments to member functions.

### Control flow and idioms

- Short `if`/`switch` expressions stay on one line (`if x { .a } else { .b }`); `wrapIfExpressionBodies` is disabled
  for that reason.
- Prefer `reduce` (including `(0..<n).reduce`) to a `var` accumulator in a `for` loop, unless it makes the code harder
  to read.
- Inline small one-off helpers into their caller, and a helper used at two sites into both. Too many small functions
  make code hard to read: a `switch` over a tuple is often clearer.
- Unwrap an optional once: `if let x { … } else { … }`, not `x ?? "—"` plus a separate nil check.
- Prefer to not use `map` on optionals (`dungeon.map { Bindable($0) }`) unless truly necessary or it truly improves
  readability; use `if let`, or `guard let` when `nil` is an error.
- Shadow a name rather than invent a new one (`var speeds = value.speeds`). Don't name a variable after a type that
  exists (`term` when there is a `Term`).
- Name a function for everything it can return, not its commonest case, and avoid names one letter-run away from a
  standard library name (`maximum` beside `max`).
- Prefer a real operator to a helper (`static prefix func -` rather than `negated`), and pass an initializer reference
  to `map`/`flatMap` (`flatMap(Die.init(sides:))`) rather than a closure.
- Use `.group(style:type:)` (`GroupFormatStyle`) for optional parentheses rather than a helper.
- A `switch` over markup tags or a parsed format has a comment on each case showing what it parses.
- Any new `RegexBuilder.Reference` uses `.synchronized(_:)` (a toolchain race; see `Reference+Synchronized.swift`).
- Never search `allCases` to test whether a value is a known option: write `X(option: value.rawValue) != nil`.
- No force unwraps on data. An unwrap that can't fail by construction is fine, such as looking up a case in its own
  `allCases` in a `Comparable` conformance. Mark unfinished work `// TODO:`. `FIXME` is Scotty's own marker: never
  write one, and remove one only when he asks.
- Comments explain why, not what; don't narrate the logic or document the obvious. A blank line and a short `//` comment
  go before each logical block of a longer function, with no blank line between a comment and its code.

### Documentation

- Every type, property, function, initializer, subscript, enum case and option gets a doc comment (one line is fine),
  internal and private ones too, including literal initializers ("Initialize ``case(_:)`` from a string literal.").
  Functions document parameters, return value and thrown errors.
- Exempt: `Codable`, `Comparable`, and other Swift and Foundation protocol requirements, `CodingKeys` and their cases,
  and attribute scope key enums.
- A blank line before every doc comment.
- When you do document a protocol requirement, copy the protocol's own wording ("Formats a value, using this style.").
- Set wording: a format style's `init` is "Creates a format style." with parameters copied from the property comments;
  an interpolation is "Appends a formatted `X`."; an attribute key's property is "Attribute holding the ``X`` that the
  text was formatted from."
- Documentation builds in Xcode without warnings. FifthEditionUI can't link to types of FifthEdition, so it names them in
  single backticks (`Creature.Skills`). A link to an overloaded method says which one it means
  (``` ``SwiftUICore/View/onRoll(perform:)-(_)->_`` ```).
- A type with a parser documents the whole format it parses in a `## Format` section of its doc comment.
- Write "a ``Dice`` formula", not "a ``Dice``": name the thing, then link the type. Say "notation" or "result", not
  "sum" or "total", unless it is one.
- Keep the humor in existing doc comments, and a light touch is welcome in new ones ("A twelve-sided die.").
- Option docs read naturally for their kind: habitats as places ("In the mountains."), languages as "Language of
  bothii.".
- Entry-point views carry a `## Styling` section describing the environment values that change them.
- Doc examples spell out the initializer of the value they format, and show the `false`/off case as well as the on.
  For a large type, show only the fields that matter, with `...` for the rest, so it's clear the others are omitted but
  required (`Spell(..., level: 3, school: .evocation, ...)`), and call `.formatted(...)` on the next line.
- Prefer `Self` in docs, tests and examples, unless the point is that the type can be named.
- Fields that contain 5etools markup say so and link `<doc:Markup>`. Formats are described in DocC articles
  (`FifthEdition.docc/`), not by pointing at a data file.
- Doc comments describe FifthEdition types and operations on them, never the 5etools JSON (its keys, modes and
  blocks such as `_copy`) or its JavaScript. Keep that relationship, where it's worth keeping, in ordinary comments
  inside the code, such as a JSON example on each case of a decoding `switch`. A `## Format` section is for text a
  parser reads, such as dice notation.
- Wording for rules types: "rules for conditions", never "condition rules"; the nested type is "Rules for a condition, as
  published in a source book."
- Format style option docs say where each is used: "Capitalize each word, as in 2024 stat blocks." / "Use lowercase, as
  in 2014 stat blocks."; "as in headers", "as in ability scores", "as in a swarm". Options used only by homebrew say
  "used by homebrew".
- In `FifthEdition.docc/FifthEdition.md`, containers go under "Parsing 5etools Data", and types that all of them
  share, such as `PublishedContent`, under "Parsing Support". Types used throughout the model, such as `Dice`, go under
  "Common Types". Don't add the parsed types themselves; the container's doc comment links them. (Nested
  `X/Rules` render as "struct Rules" in DocC topic lists, a known unsolved issue; don't reopen card-grid or parent-list
  workarounds.)
- Comments, including `// TODO:`, are sentences and end with a period. `// MARK:` lines are not.

## Modelling the 5etools schema

Ergonomic Swift over a literal transcription of the schema. `Creature` is the model for every other type.

Content is self-contained. Material Plane saves a creature in a dungeon file, which may be opened on a computer without
the source that the creature came from, and its complete stat block must still render. So resolve what a stat block
prints while decoding, such as copies and the names that homebrew gives to its own tags, and never have a view or a
format style ask for the container or its metadata. This doesn't extend to other content: a creature's lore may be
missing without its source, and so may the spells and conditions that it refers to, whose links the app can hide.

### Decoding

- Decoding must throw on anything unknown (entry type, statblock type, speed key, markup tag) so `DataTests` catches
  schema drift. No raw-JSON fallbacks, no `.other` cases. Don't parse free-form fields such as entry `data`.
- But follow Postel's law for values: don't tighten parsers to validate the schema (accepting `"+1"` is fine), and don't
  model implausible cases.
- Decode everything that the schema allows, even when no data uses it (`_versions` of a class), and check
  `copyableProps` in `util-copy.json` for whether content can be a copy. A rare value that doesn't fit the type may be
  left out if decoding it throws (more than one hit die), but never silently.
- Required identity throws when missing (`Creature` `name` and `source` are non-optional and always encoded).
- `JSONDecoder` ignores unknown keys, so decode-only tests miss dropped fields. `DataTests` compares each object's keys
  with the type's `CodingKeys`; a type it checks needs an explicit `enum CodingKeys` (synthesized ones are private).
- Hand-written coding: keys, `init(from:)` and `encode(to:)` follow the schema's property order. Shared coding keys
  live on the type as `X.CodingKeys`, grouped by struct with a comment each.
- A property that the schema doesn't have, such as `copyOf`, is still encoded and decoded, because Material Plane stores
  content with `Codable`. Its key is ours, starts with an underscore (`_copyOf`), goes last in `CodingKeys`, and must
  not be one that 5etools uses.
- Helpers use configuration coding (`CodableWithConfiguration`), never wrapper types: `TagCoding` with
  `configuration: .tag`; `Ability` with `configuration: .abbreviated` wherever data writes `"str"`/`"dex"`.
- A type that the data writes as an abbreviation (`ItemType` as `"M"`) codes it with `TagCoding`, and its raw value is
  the name (`"Melee Weapon"`).
- No Codable for an identifier type unless something actually decodes it.
- Collections are non-optional with empty defaults (`Set<Damage>` decoded with `?? []`), not optionals.
- Coding gotchas: Foundation provides configuration coding only for `Optional` and `Array` (`Set` is in
  `Set+Coding.swift`; nothing for `Dictionary`); a protocol refining another must redeclare its associated type; a
  dictionary key type needs `Codable` as well as `CodingKeyRepresentable` to decode `[Key: Value]`; synthesized
  `Codable` can't be added from another file.
- **No coding path may use `description`**, `formatted(...)`, an unpinned `NumberFormatter`, or `localized*` string
  methods. Give the type an internal locale-independent `string` paired with `init(string:)`; `description` may follow
  the locale but library code never uses it, directly or via interpolation.
- Parsed types are `ExpressibleByStringLiteral` like `Dice` and `UID`: the literal init calls the failable one and
  `fatalError`s on failure. Their tests include the standard literal test.
- Decode structured duplicates of a type's entries (background skills and the like, as with creature tags) for indexing,
  but don't format them; the entries are what is shown.
- Resolve `_copy` and `_versions` while decoding: the caller supplies parents through a `DecodingConfiguration`
  (`Creature.DecodingConfiguration`, `CopyDecodingConfiguration`), with no store. Each version follows its content.
- Which string fields hold markup is decided by what the 5etools JavaScript passes through `render`; fields it inserts
  as raw HTML are plain text.

### Shape and naming

- Property order in content types follows `Creature`, with a `// MARK:` per group: **Name** (name, alias), **Source**
  (source, page, srd, srd52, basicRules, basicRules2024, isLegacy, otherSources, additionalSources, referenceSources,
  reprintedAs), **Stats** (type-specific), **Entry** (entries), **Tags**, **Media** (hasFluff, hasFluffImages last).
  Memberwise init arguments follow property order; coding still follows schema order. The type's `static let entity`
  isn't among them: it goes first in the extension that conforms to `PublishedContent` or `CodableContent`.
- Every content type conforms to `PublishedContent` (entity, name, source, page, srd, srd52, basicRules, basicRules2024,
  reprintedAs), even where the schema omits some of them. It refines `CodableContent` (entity, name, source, and
  `Codable`), which `Book`, `Adventure`, and lookup data with no page (`ItemEntry`) conform to by itself.
  Content with `hasToken` also conforms to `TokenProviding`, which gives it a `tokenPath`.
- Every container of content conforms to `ContentContainer`, which lists the `collections` of `CodableContent` that it
  holds. A collection only says its `entity` when it differs from the type's (`.init(\.groups, entity: .itemGroup)`), but
  always gives the `location` of its files: the static `location` of the container, or `fluffLocation` for fluff
  (`.init(\.fluff, location: fluffLocation)`). Only those of `Homebrew`, which isn't found at a fixed place, have none.
  Add new containers to `DataTests.publishedContainers`. `SpellSources` doesn't conform. One whose content may be a copy
  also conforms to `CopyableContentContainer`; add it to `DataTests.copyableContainers` instead, unless it needs
  templates. `Books` and `Adventures`, which have the text of each in a file of its own, also conform to
  `PublishedCorpusContainer`.
- References to other content by `name|source` decode to the shared `UID` struct, not a string.
- `Set` over `Array` when the order can be recomputed: make the element `Comparable` in print order and sort when
  encoding or formatting. Keep arrays where the author's order carries meaning (`[Entry]`, file containers, prose
  lists, table columns). To decide, check both the data and the 5etools renderer: if `render.js` sorts the list before
  printing, it is a `Set`.
- "Formatting first": hold whatever prints as one line in a type that formats directly, usually a `Set` of a Comparable
  enum in print order (`Spell.components`, `Speeds`). Fold keys that encode one value into one property.
- `Comparable` orders must make sense to a reader, not just be total (dice compare by exact average, then by the
  structure of the notation). Never order by `description`. Every Comparable type gets the law tests (copy
  `SusceptibleComparableTests`).
- Ranges of amounts are `ClosedRange` (`.timed(0...10, .minute)` is "up to 10 minutes").
- Equality and hashing of `UID` ignore case on purpose; any deliberate departure like that carries a comment saying so.
- Open sets of names with no fixed members (`Disease("Cackle Fever")`, `Script("Draconic")`) are `RawRepresentable`
  structs over `String` with `init(_:)`, coded as a single string.
- Open enumerations (values the data may extend) are `@RawRepresentableOptions` structs with
  `public static var option: Self`, `@Option("…")` for a differing raw value, every option documented. Closed core rules
  (`Skill`) stay enums. Unknown names print and parse as written: format styles apply case only to known options, and
  parsers match known names case-insensitively with `X(option:) ?? X(rawValue:)`. An options struct nested in a
  `public extension` needs explicit `public` on each option. RawRepresentableOptions is Scotty's own package
  (`keybuk/RawRepresentableOptions`), tracked on its `main` branch.
- Never switch on, compare or parse a `String` property. Reuse the `enum` or options type that exists for the value;
  otherwise a closed set of values is an `enum`, and a set that the data may extend is `@RawRepresentableOptions`. Text
  that is parsed is a `RawRepresentable` struct over `String`, whose computed properties get and set what it holds while
  the rest stays as written (`Entry.Table.ColumnStyle`).
- Name enum cases to read as a phrase after the property (`.until([.dispelled])`, `.permanent`). Nest an enum under the
  type it describes (`SpellSchool.Subschool`).
- An enum decoded from a JSON `type` key is `XType` with property `type` (`Language.LanguageType`); if the schema's
  own `type` key gets in the way, rename that one instead (`entryType`).
- Rules text is `X.Rules` nested under the identifier `X` (always plural: `.rules`, `.Rules`, `RulesEntry`). Don't
  add lookup methods, stores or a shared context for finding content; Scotty will revisit stores once all the data is
  in.
- Containers are plain plurals named for the Swift type (`Spells`, `Skills`), and so are the arrays of content in them
  (`Bestiary.creatures` for the `monster` key, `Books.books`), with the singular key as the raw value of the coding key;
  never "Compendium", never `XList`; use a collective noun when a plural is awkward (`Taxonomy`). Don't use the
  5etools name when it is awkward in Swift (`Rule`, not `VariantRule`). Avoid names FifthEditionUI would itself use for a
  view, and never shadow Swift types (`Range`). `Reference` in a type name is reserved for the SRD `Reference` type.
- Don't use "Real" in names (`DataTests`). Environment variables start with `FIFTHEDITION_` and are named constants.
- Domain helpers live on the domain type (`Ability.abbreviation`), not in the parser that uses them. Behaviour always
  true of a model type belongs on the model (`Creature.sortedTraits`, `Entry.Options.sortedEntries`), public and tested.
- Rules details Scotty has decided: a dice average is worked out exactly for the whole notation, then rounded down once
  (1d8+1d6 is 8, -1d6 is -4); a fractional dice count rolls and averages as its whole part; creatures have challenge
  ratings, not levels.
- `Dice` should represent anything in the books (and keep/drop for the app's own rolls); extend it rather than leaving
  text unparsed.

## Format styles

- Copy `Die.FormatStyle`: `X.FormatStyle` returns `String` and `X.FormatStyle.Attributed` (via `.attributed`) returns
  `AttributedString`. Write the attributed one first and make the `String` one
  `String(attributed.format(value).characters)`. Provide `.locale(_:)` and a static accessor (`.die`, `.dice(roll:)`).
- **No `edition:` parameter.** Books shift style gradually, so each difference gets its own property: `case`
  (capitalized vs lowercase), `number` (cardinal "Level 1" vs ordinal "1st-level"), and so on. Options are enums
  (`.shown`/`.hidden`), never `Bool`, with each case documented by the stat block generation that uses it. The case for
  2024 goes first, and the case for 2014 second.
- A format style covers a value: each value type gets its own (`SpellSchool.FormatStyle`, `SpellLevelFormatStyle`,
  `EffectShape.FormatStyle`), never a style over the whole parent (`Spell`). Several properties may be grouped into a
  struct with its own style. Collections get a `ListFormatStyle` that takes the collection and sorts its elements
  (`.activationTimes()`), declared in its own extension after the member style's static accessor. A style that formats
  a nested value takes that value's format style as a member with a sensible default (`distanceStyle`).
- Don't add a type only so that it can carry a format style. Text or a number that nothing parses stays a plain `String`
  or `Int`, with a top-level format style named for what it formats (`SpellLevelFormatStyle`, `DeityTitleFormatStyle`).
- When a view has to sort a list or build text inside a property, the format style isn't doing enough. Where the books
  or 5etools join several logical properties on one line, the view may join their formatted values into a single
  `Text` (as the creature and spell stat views do), and may append a tag or parenthesized list from another property
  with a localized string ("%@ or Ritual").
- Name option enums for what varies, with cases that read as the choice (`singular: .named/.counted`,
  `plural: .internal/.unmarked`, `case: .capitalized/.sentence/.lowercased`, `number: .cardinal/.ordinal`).
- `.titleCased` leaves short words such as "of" in lowercase, and `.capitalized` doesn't. Use the one that says what the
  style does, and `.titleCased` for any name that may have such a word.
- Don't add wrapper format styles or new attribute scopes. Prefer a property on the existing model format style
  (`AbilityModifier.FormatStyle(roll:)`). Attribute keys are top-level in `FifthEditionAttributes`, laid out as the
  existing ones in `Formatting/AttributeScopes.swift` (key enum with `typealias Value` and `static let name` on adjacent
  lines, then the property; accessor `fifthEditionAttributes`).
- Set attributes (such as `roll`, `link` targets, the value formatted) where the text is formatted, never by
  post-processing runs.
- Use Foundation formatters, never hand-rolled text: `.number.sign(strategy: .always())`, list styles for "a or b"
  (`[AttributedString].formatted(.list(type:width:).locale(…))`), `.ordinal`. Lists of two with `.or` have no comma; don't
  special-case it. Foundation has no ordinal words ("second"), so a line that needs them is a whole localized string
  per case with `.ordinal` as the fallback. `AttributedStringStyle()` has no public initializer: outside the library,
  write the list style's type out in full.
- Format markup with `text.formatted(.markup.attributed.locale(locale))`, not by calling `MarkupFormatStyle` directly.
- To change the case of text that may hold markup, change the case of the finished `AttributedString` with the internal
  `AttributedString.capitalized`/`lowercased()`, which keep the runs.
- Set the locale once, on the outermost style, after `.attributed` (`.dice().attributed.locale(x)`); list and group
  styles pass their locale to their member style.
- Game terms are English whatever the locale: use plain `.capitalized`/`.lowercased()`/`.uppercased()` with the comment
  `// Capitalization of English game term not localized.` at each site.

## Localization

- Every user-visible string is localized with `bundle: .module` (`String(localized:bundle:locale:)`,
  `AttributedString(localized:bundle:locale:)`, `Text(…, bundle: .module)`), carrying the style's `locale` through.
  Separators ("; ", ", ") come from the catalog, and a line with several parts is one whole localized string.
- Localize when text is displayed, not when a value is made. A model value keeps its properties and references, and a
  function that takes a `locale`, such as `Item.printedEntries(using:edition:locale:)`, builds the text from them.
- Each catalog entry gets an accurate hand-written `comment`; no `isCommentAutoGenerated`. An entry with several
  arguments carries an `en` localization with positional `%1$@`, `%2$@`, state `new`.
- Custom `LocalizedStringKey.StringInterpolation` overloads carry
  `@_semantics("swiftui.localized.appendInterpolation_@_specifier")` so the compiler extracts their keys; keep every
  key in the catalog in step by hand.
- Keep preview text out of the catalog: `Text(verbatim:)`, or interpolate a `String` variable with the comment
  `// Prevent preview text from appearing in string catalog.`
- Edit `.xcstrings` as JSON but write it back exactly as Xcode does
  (`json.dumps(d, indent=2, separators=(',', ' : '), ensure_ascii=False)`, no trailing newline, keys in Finder order,
  empty `{\n\n}` entries preserved). On a rebase conflict, take the union of both sides' keys.

## Markup and entries

- `Entry` keeps its strings as `String`; markup (`{@tag …}`) is parsed on demand into `AttributedString` with
  `AttributedString(markup:locale:)` (`throws(MarkupError)`), or `MarkupFormatStyle` where formatting can't throw.
  Standard Foundation attributes for bold/italic, FifthEdition attributes for the rest.
- Markup types and model types are the same types: a markup roll holds `Ability`, `AbilityModifier`, `Skill`, `Dice`,
  not parallel markup-only types. Don't add a type that bridges two representations; change the original to the right
  shape.
- **One way to style text.** The model produces an `AttributedString` with FifthEdition attributes; the UI resolves it
  with a `MarkupStyle` (`style.resolve(…)`) and appends it. Every interpolation has that shape and takes a required
  `style:` and `locale:`: `\(value, format:, style:, locale:)`, `\(markup:style:locale:)`, `\(entry:style:locale:)`.
  Styles are passed as `any MarkupStyle`; the environment's style is `.markupStyle(_:)`.
- Fields that should be entries become `Entry`/`Entry?`; check `Entry.isText` to choose between text and an
  `EntryView`.
- In FifthEditionUI, read FifthEdition attributes with `run[Key.self]`; dynamic members such as `font` and `color`
  resolve to SwiftUI's.
- `Entry` is `ExpressibleByStringInterpolation`, but `"a" + "b"` in an `[Entry]` literal is a `String`: wrap it in
  `.string(...)`.
- A roll whose result the app stores needs its own `MarkupRoll` case (`hitPoints(_:given:)`), so `onRoll` knows what
  was rolled.

## FifthEditionUI views

- Views do layout only: names, order, visibility and which stats appear. All text formatting and sorting happens in
  format styles or on the model. Views may join several formatted properties into a single line of `Text` where the
  books or 5etools print them on one line.
- An empty stat usually shows "—".
- Public entry-point views are `XView` or a stat block name (`EntryView`, `CreatureStats`); internal building blocks are
  named descriptively (`EntryList`, `EntryItem`, `CreatureSection`). Every view file has a `#Preview`, internal views
  included.
- Inside a view: `@Environment` properties first, then shared `static let` constants, then stored properties, then
  `init`, `body`, and private functions in the order `body` uses them. A constant used by a single function goes right
  before that function. Stored properties are `private`, so every view has an explicit `init`.
- Environment values use `@SwiftUI.Entry` (bare `@Entry` clashes with the `Entry` type).
- Views that differ by edition are `ModernX` and `LegacyX`, with an entry-point `X(x:edition: Edition? = nil)` that
  uses the content's own `edition` when it is `nil`. Every view of the set takes `edition:`, even one that ignores it.
  Previews: "Inferred (Modern)", "Inferred (Legacy)", "Modern (Forced)", "Legacy (Forced)".
- Specialized building blocks are top-level internal views (`EntryList`, not `EntryView.List`), so they don't shadow
  SwiftUI's `List`, `Table` or `Image`.
- Each view takes each model type directly through its own `init`; no ad hoc conversions in view files.
- Sibling APIs added in different PRs match in form (`onRoll`/`OnRollModifier` and
  `onOpenReference`/`OnOpenReferenceModifier`).
- Make a model type `Identifiable` in a FifthEditionUI extension rather than keeping a second piece of state for
  `popover(item:)`.
- `@State var x = otherProperty.y` isn't valid in a view or a `#Preview`; don't write it in doc examples either.
- A `ViewModifier` is named for its method: `onRoll` → `OnRollModifier` in `OnRoll.swift`. Logic about a helper enum is
  a function on that enum.
- Three or more views repeating the same modifier chain get a wrapper function.
- A view whose `body` is a `VStack` that can be placed in another stack, such as a stat block, ends it with
  `.idealHeight()`. Otherwise the outer stack can offer it too little height, and its text is truncated.
- Don't indent a large block of a view to put it in another container or an `if`: move the block to its own private
  property or function, so that the diff shows only what changed.
- Previews exercise the standard initializer; never add API for a preview. One preview per thing shown; combinations
  get their own named `#Preview("With References")`. Previews of tap actions show the result in a popover
  (`popover(item:)`; `MarkupReference`/`MarkupRoll` are `Identifiable` in the UI target).
- Mark an API whose obvious spelling silently does the wrong thing as a foot-gun and remove that path.

## Tests

- Swift Testing, one `struct` suite per area. Suites are sorted alphabetically within a file; the tests inside a suite
  keep the logical order they were written in. Inline JSON fixtures. No helper enum when a suite can hold the shared
  statics.
- Build a `Dice` notation with operators, count first, as it is written: `2 * .d6 + 4`, `.d8 + 3 * .d6`, and `.dice(.d6)`
  for a single die by itself. Use `.dice(_:count:selection:)` for a selection or a count that is itself rolled and added
  to, and `Dice(_:count:modifier:)` for a modifier that may be negative. Tests of an `init` or an operator spell out the
  cases. In an `#expect`, write `4 * .d6 + 10 as Dice`, because the compiler is slow to find the type without it.
- `Set` properties encode in no particular order; `testCodable` compares normalized JSON for that reason.
- Coding tests use `testCodable(json:value:)`; don't repeat a long JSON as `encodedJson:`. Fix the input to the canonical
  form, or put the alternate form in its own short test.
- Format style tests name the result `formatted`; `description` is only for the `description` property.
- Unknown-name tests use names whose capitalization shows ("tlhIngan Hol", "SpideySense").
- Write `FifthEdition.Tag` in type positions (it clashes with `Testing.Tag`). Use `#require(…)`, not `!`, in tests.
- Generic helpers get unit tests (`FifthEditionUITests` uses `@testable import FifthEditionUI`).

## Working with Scotty

- **Slow down.** Scotty reviews one piece at a time. While a pull request is in review, act only on his comments on
  it: don't start later work, rebase the branches above it, or raise questions about later pull requests until it
  merges.
- **Scotty decides the API.** Scotty decides anything that changes the shape of the public API or the plan. Make
  reversible changes and say what you chose; ask before irreversible ones. Flag your own unconfirmed design choices in
  the PR description.
- **Recommend the best choice.** Give Scotty a plain recommendation with the requirement-level reasoning, not a menu of
  options.
- **Write and stick to the roadmap.** Keep a running list of follow-up work Scotty asks for, and don't start roadmap
  items until he asks.
- **Small pull requests, small stacks.** One concern per pull request (for example one type, format style, view).
  Split early; "this PR is too large and needs to be broken up" is a review comment to avoid. Open only the one or two
  pull requests he is about to review, and keep later work on local or unpushed branches until the earlier ones merge.
- **Discuss design in text first** when he asks, and write no code until he agrees. Take his design as the basis,
  fill its gaps with concrete answers and a recommendation, and ask only what you can't decide. Don't count as gaps
  in his design things your own proposal also glossed over.
- **A question is a question.** "Why is this still needed?" asks for an answer, not a change: answer it and wait.
- **Infer the consequential changes.** When a comment asks to move or rename something, also move or rename the
  related files (format styles, Codable extensions, tests) to match. "Always infer changes like that."
- **Keep diffs minimal.** He questions any unexplained change, such as an added `return` or a vague comment.
- **Never say something was agreed** unless he said so. Say which reading of an ambiguous request you chose.
- **Every question you ask on GitHub must also be in your summary to him in chat.** Outdated review threads collapse
  and the question gets lost.
- **Don't take the wheel without asking.** Scotty often has his own debug build of the app running while he reviews.
  Don't drive the app on his screen while it's in use.
- **Check your own scripted edits.** After a scripted replace across files, grep for what else it matched.
- **Track removed TODOs.** When you remove a `FIXME`/`TODO` block, tell Scotty and add its text to the follow-up list.
- **Try things before you claim.** Never claim a language or framework limitation you haven't tried. Test it on a Mac
  or in CI before designing around it or telling Scotty.

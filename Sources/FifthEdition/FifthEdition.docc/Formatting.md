# Formatting Values

Turn values into the text of a stat block, as plain or attributed strings, and display that text in a view.

## Overview

The types in FifthEdition hold what a source book means, rather than the text it prints. A creature's speeds are a
``Speeds``, and its hit points a ``HitPoints``. Getting from there to a line of a stat block takes up to three steps:

1. A format style turns the value into text, as a string or an attributed string.
2. Interpolation joins the text of several values into a line.
3. A markup style, from the FifthEditionUI module, decides how the attributes of the text look on screen.

Text that isn't going to a SwiftUI view, such as a line in a log, needs only the first two.

## Format Styles

Each type that a stat block prints has a `FormatStyle`, used in the same way as those Foundation has for numbers and
dates. Call `formatted()` for the usual format, or `formatted(_:)` with a style to choose another:

```swift
let hitPoints: HitPoints = "19d12 + 133"
hitPoints.formatted()
// "256 (19d12 + 133)"

let speeds: Speeds = [.walk: [40], .climb: [40], .fly: [80]]
speeds.formatted(.speeds(case: .capitalized))
// "40 ft., Climb 40 ft., Fly 80 ft."

speeds.formatted(.speeds(case: .lowercased))
// "40 ft., climb 40 ft., fly 80 ft."
```

A value that has no type of its own has a style named for what it is. The level of a spell is an integer, so has to be
given its style:

```swift
3.formatted(.spellLevel())
// "Level 3"
```

### Matching a Stat Block

The defaults match the stat blocks of the 2024 books. There is no option that chooses an edition, because the books
changed their style a little at a time. Instead, each difference is an option of its own, and the documentation of its
cases says which stat blocks use it:

```swift
3.formatted(.spellLevel(case: .capitalized, number: .cardinal))
// "Level 3", as in 2024 stat blocks.

3.formatted(.spellLevel(case: .lowercased, number: .ordinal))
// "3rd-level", as in 2014 stat blocks.
```

A name that FifthEdition doesn't know, such as a damage type from homebrew, is printed as its author wrote it, whatever
the option for capitalization.

### Formatting Collections

A property that prints as a list has a style for the whole collection, usually with a plural name. It puts the values in
the order the books print them, and chooses the separators, so there is no need to sort or join them first:

```swift
let immunities: Set<Susceptible> = [.condition(.poisoned), .damage(.poison), .damage(.fire)]
immunities.formatted(.susceptibles(case: .lowercased))
// "fire, poison; poisoned"
```

### Choosing a Locale

Styles use the current locale unless given another with `locale(_:)`. A style passes its locale on to those it uses
for the parts of a value, so set it once, on the outermost style:

```swift
hitPoints.formatted(.hitPoints.locale(Locale(identifier: "en_US")))
```

The locale decides how numbers and lists are written, and the translation of the words around them. The names of game
terms, such as skills and damage types, are always in English.

## Attributed Strings

A string keeps the text and forgets the value. Use the `attributed` property of a style for an `AttributedString`, which
records in its attributes what each part of the text was formatted from:

```swift
let attributed = hitPoints.formatted(.hitPoints.attributed)
String(attributed.characters)
// "256 (19d12 + 133)"

for run in attributed.runs {
    if let roll = run.roll {
        // The text of this run is "19d12 + 133", or part of it, which rolls the hit points.
    }
}
```

The attributes are those of the ``Foundation/AttributeScopes/FifthEditionAttributes`` scope. Most are named for the type
that was formatted, such as `hitPoints`, `dice`, and `die`. Attributes of the parts are kept inside those of the whole:
in this example the `hitPoints` attribute covers all of the text, and the `dice` and `roll` attributes only the
formula.

Three kinds of attribute mean more than where the text came from:

- `roll` holds a ``MarkupRoll`` that the text invites the reader to make. Hit points always have one. For others the
  style can't know what the roll is for, so give it one, as in `.dice(roll:)` or `.abilityModifier(roll:)`.
- `reference` holds a ``MarkupReference`` to other content, such as a spell.
- `textStyle` holds a ``MarkupTextStyle``, for styles that have no standard attribute, such as an underline.

The last two come from inline markup. A format style parses the markup in the values it formats, so its text can have
any of the attributes described in <doc:Markup>. For a string of markup that is not part of another value, use
``MarkupFormatStyle``.

## Interpolating Values into Attributed Strings

Foundation can interpolate a value into a localized `AttributedString` using a format style. Use the `attributed` form
of the style, and the attributes of the value become those of its part of the result:

```swift
let dice: Dice = "8d6"
let damage = Damage.fire

let attributed = AttributedString(
    localized: "\(dice, format: .dice.attributed) \(damage, format: .damage().attributed) damage",
    locale: locale,
)
// "8d6 Fire damage"
```

Without `attributed` the text is the same, but the interpolated value is a plain string and has no attributes. An
`AttributedString` that has already been formatted can be interpolated as well, and also keeps its attributes.

The `locale` of the string is used for the values interpolated into it, so the styles don't need one of their own.

Prefer interpolation to joining strings with `+`. The whole line becomes a single key in the string catalog, such as
`%@ %@ damage`, so a translation can put the values in a different order. The format styles of FifthEdition are
themselves written this way.

## Formatting Entries

An ``Entry`` has no format style, because most kinds of entry aren't a line of text: a list or a table needs a view to
lay it out. Those that are text, being strings, numbers, bonuses, dice, and inline entries made only of those, can be
made into an attributed string with ``Foundation/AttributedString/init(entry:locale:)``:

```swift
let entry: Entry = "The target has the {@condition poisoned} condition."
AttributedString(entry: entry)
// "The target has the poisoned condition."

let list: Entry = .list(.init(items: ["A torch", "A rope"]))
AttributedString(entry: list)
// nil

let bonus: Entry = .bonusSpeed(.init(value: 10))
AttributedString(entry: bonus)
// "+10 ft."
```

The markup in the strings is parsed, so the text has the same attributes as text from ``MarkupFormatStyle``. Check
``Entry/isText`` to find out which kind an entry is without formatting it.

The properties of other types that hold an entry follow the same rule. Where a value such as ``Creature/Skills`` has an
entry for its special cases, its format style includes the entry when it is text, and otherwise leaves it out for a
view to display.

An ability formula isn't text either, because the books set each on a centered line of its own. `EntryView` displays
them, with those for save DCs and attack modifiers in the format style set by `abilityFormulaStyle(_:)`. To make the
line yourself, use the format styles of ``Entry/AbilityFormula`` and ``Entry/AbilityGeneric``. That of
``Entry/AbilityFormula`` has an option for each difference between the books:

```swift
Entry.AbilityFormula(name: "Spell", attributes: [.charisma])
    .formatted(.abilityDc())
// "Spell save DC = 8 + Charisma modifier + Proficiency Bonus"

Entry.AbilityFormula(name: "Spell", attributes: [.charisma])
    .formatted(.abilityDc(case: .lowercased, order: .proficiencyFirst, possessive: .shown))
// "Spell save DC = 8 + your proficiency bonus + your Charisma modifier"
```

## Formatting Spellcasting

``Spellcasting`` prints as several paragraphs, so has no format style for the whole. What does have one is
``Spellcasting/Casting``, which formats the heading in front of each line of spells. The same number of uses reads
differently in each ``Spellcasting/List``, so the style is given the list that the casting is in:

```swift
Spellcasting.Casting.uses(3, each: true).formatted(.casting(in: .daily))
// "3/day each"

Spellcasting.Casting.uses(3).formatted(.casting(in: .charges))
// "3 charges"

Spellcasting.Casting.slots(level: 1...1, slots: 4).formatted(.casting(in: .spells))
// "1st level (4 slots)"
```

The heading comes without its colon. Each ``Spellcasting/Spell`` after it is a string of markup that refers to the
spell, such as `{@spell fireball|XPHB}`, so format its ``Spellcasting/Spell/entry`` with ``MarkupFormatStyle``. Both
lists and castings sort into the order a stat block shows them:

```swift
for list in spellcasting.spells.keys.sorted() where !spellcasting.hidden.contains(list) {
    for (casting, spells) in (spellcasting[list] ?? [:]).sorted(by: { $0.key < $1.key }) {
        let heading = casting.formatted(.casting(in: list))
        let names = spells.filter { !$0.isHidden }.map { $0.entry.formatted(.markup) }
        print("\(heading): \(names.formatted(.list(type: .and, width: .narrow)))")
    }
}
// At will: detect magic, light
// 2/day each: fireball, invisibility
```

The entries before and after the spells, ``Spellcasting/headerEntries`` and ``Spellcasting/footerEntries``, are
formatted like any others.

## Displaying Text with a Markup Style

SwiftUI displays the standard attributes of an attributed string, such as bold and links, and ignores those of
FifthEdition. Given to a `Text` as it is, the text of a roll looks like any other, and tapping it does nothing.

A markup style turns one into the other. `MarkupStyle` is a protocol in the FifthEditionUI module with a single method,
`resolve(_:)`, which takes an attributed string with FifthEdition attributes and returns it with SwiftUI attributes
added. `DefaultMarkupStyle` applies the fonts, colors, and underlines of the `textStyle` and `color` attributes, and
gives rolls and references the links that the `onRoll(perform:)` and `onOpenReference(perform:)` modifiers respond to.

Despite the name, a markup style is not only for inline markup. It applies in the same way to the attributes set by a
format style, so the hit points of a creature and the damage of its attacks can both be tapped to roll.

### Setting the Style

The style is part of the environment, and is the default style unless set. Set it once for a hierarchy of views:

```swift
CreatureStats(creature: creature)
    .markupStyle(.materialPlane)
```

The views of FifthEditionUI, such as `CreatureStats`, `SpellStats`, and `EntryView`, read it from there. Displaying
content with those views never requires a style to be given.

### Displaying Entries and Spellcasting

Use `EntryView` for entries, whether or not they are text. It displays text with its markup in the style from the
environment, lays out structures such as lists, and passes the same style down to the entries inside them:

```swift
EntryView(spell.entries)
    .markupStyle(.materialPlane)
```

Spellcasting is displayed by the same view, as an entry of its own:

```swift
EntryView(.spellcasting(spellcasting))
```

The views for a whole creature or spell, `CreatureEntries` and `SpellEntries`, use `EntryView` in turn, so take their
style in the same way. `CreatureEntries` also puts spellcasting in the section of the stat block that it belongs to.

### Interpolating Values into Text

FifthEditionUI adds interpolations to SwiftUI's `Text` that format a value, resolve its attributes, and append the
result. These do require a style, because an interpolation has no access to the environment. Read the style and the
locale in the view, and pass them both:

```swift
struct HitPointsView: View {
    @Environment(\.locale) private var locale
    @Environment(\.markupStyle) private var markupStyle

    let hitPoints: HitPoints

    var body: some View {
        Text("Hit Points \(hitPoints, style: markupStyle, locale: locale)")
    }
}
```

There are three forms:

| Interpolation | Appends |
| --- | --- |
| `\(value, format: format, style: style, locale: locale)` | A value, in the usual format when `format` is omitted. |
| `\(markup: string, style: style, locale: locale)` | A string containing inline markup. |
| `\(entry: entry, style: style, locale: locale)` | An ``Entry`` that is text, as given by ``Entry/isText``. |

Give `format` the plain style, as in `format: .speeds(case: .lowercased)`. The interpolation uses its `attributed` form
itself.

An entry that is not text appends nothing, so interpolate an entry only to join it with other text, and check
``Entry/isText`` first:

```swift
if entry.isText {
    Text("**Saving Throws** \(entry: entry, style: markupStyle, locale: locale)")
} else {
    EntryView(entry)
}
```

The `style` has no default. Falling back to the default style would ignore the one set in the environment, and the text
would look right until somebody set another. The `locale` may be omitted, but is then the current locale rather than
that of the environment.

> Important: Leaving out `style` does not always fail to compile. SwiftUI has an interpolation of its own that takes any
> format style, so `Text("\(dice, format: .dice)")` displays the dice as plain text, which can't be tapped, and ignores
> the markup style.

### When to Specify a Style

| To | Markup style |
| --- | --- |
| Display content, entries, or spellcasting with a FifthEditionUI view | Not needed. The view uses the environment. |
| Change how those views display text | Set with `markupStyle(_:)` on the view, or one that contains it. |
| Interpolate a value, markup, or an entry into `Text` | Required. Pass the style from the environment. |
| Create a view with `Text(markup:style:locale:)` | Required. Pass the style from the environment. |
| Display an `AttributedString` made with a format style | Call `resolve(_:)` before giving it to `Text`. |
| Use text where there is no environment, such as a preview | Pass `.default`. |
| Format a value as a `String`, or read its attributes | Not needed. A markup style only affects display. |

For an attributed string of your own, resolve it last, once it has been put together:

```swift
Text(markupStyle.resolve(attributed))
```

### Creating a Markup Style

To change how text looks, create a type that conforms to `MarkupStyle`. Most styles want to change a few things and keep
the rest, so begin with the result of `DefaultMarkupStyle` and adjust the runs that have the attributes of interest.
This one colors the text of rolls, and prints the names of spells in italics:

```swift
import FifthEdition
import FifthEditionUI
import SwiftUI

struct MaterialPlaneMarkupStyle: MarkupStyle {
    private typealias Attributes = AttributeScopes.FifthEditionAttributes

    func resolve(_ markup: AttributedString) -> AttributedString {
        var resolved = DefaultMarkupStyle().resolve(markup)
        for run in resolved.runs {
            // Hit points, attacks, damage, and anything else that can be rolled.
            if run[Attributes.RollAttribute.self] != nil {
                resolved[run.range].swiftUI.foregroundColor = .orange
            }

            // Spells, keeping any other style that the text has.
            if case .content(.spell, _, _) = run[Attributes.ReferenceAttribute.self] {
                let intent = run.inlinePresentationIntent ?? []
                resolved[run.range].inlinePresentationIntent = intent.union(.emphasized)
            }
        }
        return resolved
    }
}
```

Read the attributes by their keys, as here. Names such as `font` exist in both FifthEdition and SwiftUI, and
`run.font` is the one from SwiftUI. Set attributes from the `swiftUI` scope, or the standard ones from Foundation, since
those are what `Text` displays.

Add a static member to use the style by name, in the same way as `.default`:

```swift
extension MarkupStyle where Self == MaterialPlaneMarkupStyle {
    static var materialPlane: Self { .init() }
}
```

Then set it for the views that should use it:

```swift
CreatureEntries(creature: creature)
    .markupStyle(.materialPlane)
```

The default style is also what gives rolls and references their links. A style that begins with `markup` itself, rather
than the result of the default style, displays text that can't be tapped, which suits a page to be printed. It then has
to display everything else that matters to it as well, such as underlines and superscripts.

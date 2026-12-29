# Inline Markup

Parse the `{@tag ...}` markup found in strings into attributed strings.

## Overview

Strings such as those of an ``Entry`` may contain inline markup that styles text, links to other content, and marks up
dice that can be rolled. The properties holding these strings keep them as written. To display one, parse it with
``Foundation/AttributedString/init(markup:locale:)``:

```swift
let string = try AttributedString(markup: "{@atk mw} {@hit 5} to hit, reach 5 ft. {@h}{@damage 1d8 + 3} slashing.")
// Melee Weapon Attack: +5 to hit, reach 5 ft. Hit: 1d8 + 3 slashing.
```

Each tag is replaced by its display text, and what the tag meant is recorded in the attributes of that text.

Properties that may contain markup say so in their documentation. Format styles parse the markup of the values they
format, and ``MarkupFormatStyle`` does the same for a string on its own, formatting a string with markup that
is not valid as written rather than throwing an error.

### Format

A tag is written between braces, beginning with `@` and the name of the tag. The rest of the tag is its text, which is
split into arguments by pipes:

```
{@spell fireball|XPHB|a ball of fire}
```

Arguments are positional, and each tag gives them its own meaning. Trailing arguments may be omitted, and an argument
may be left empty to use its default, as in `{@creature goblin||goblins}`. A pipe that is not a separator is escaped
with a backslash.

The text of a tag may itself contain tags, such as `{@b {@dice 1d6} fire}`. The attributes of the outer tag apply to
the text of the inner tag as well, and where both set the same style, the styles are combined.

Parsing throws a ``MarkupError`` for a tag that is not known, and for a value that does not have the form its tag needs,
such as dice that are not a ``Dice`` notation, a modifier that is not a whole number, or an ability or skill that is
not known. Optional arguments may be missing, and text beginning with a tag that is never closed is kept as written.

Two other forms use braces. A variable such as `{=amount1/v}` is filled in with an amount when it appears in the text
of an ``Entry/Ingredient``, and is otherwise kept as written. Either way it is marked with the `variable` attribute.
Text beginning `{#`, such as `{#itemEntry ...}`, names text that items share, and is left alone.
``Item/printedEntries(using:edition:locale:)`` puts that text in its place.

### Attributes

Styles that Foundation has an attribute for use it, so they display without further work. Everything else uses an
attribute in the ``Foundation/AttributeScopes/FifthEditionAttributes`` scope:

| Attribute | Value | Meaning |
| --- | --- | --- |
| `inlinePresentationIntent` | `InlinePresentationIntent` | Bold, italic, strikethrough, and code. |
| `link` | `URL` | Link to a web page. |
| `textStyle` | ``MarkupTextStyle`` | Styles that have no standard attribute. |
| `color` | `String` | Color of the text, as hexadecimal digits or the name of a color variable. |
| `highlightColor` | `String` | Color of the highlight, in the same form. |
| `font` | `String` | Name of the font. |
| `tooltip` | `String` | Text to show when hovering over the text. |
| `footnote` | ``MarkupFootnote`` | Footnote attached to the text. |
| `homebrew` | ``MarkupHomebrew`` | Text was added or changed by homebrew. |
| `unit` | ``MarkupUnit`` | Unit chosen from its singular and plural. |
| `label` | ``MarkupLabel`` | Fixed text introducing part of an action. |
| `difficultyClass` | ``MarkupDifficultyClass`` | Difficulty class. |
| `roll` | ``MarkupRoll`` | Dice that can be rolled. |
| `reference` | ``MarkupReference`` | Other content the text refers to. |
| `variable` | `String` | Name of a variable, whether or not it was filled in. |

Read them from the runs of the parsed string:

```swift
for run in string.runs {
    if case let .content(entity, name, source) = run.reference {
        // Link the text of the run to the content.
    }
}
```

## Tags

In the tables that follow, arguments are named in the order they are written, and those in italics are optional.

### Text Styles

These tags take the text to style as their only argument, except where shown.

| Tag | Attributes |
| --- | --- |
| `{@b}`, `{@bold}` | `inlinePresentationIntent` of `stronglyEmphasized` |
| `{@i}`, `{@italic}` | `inlinePresentationIntent` of `emphasized` |
| `{@s}`, `{@strike}` | `inlinePresentationIntent` of `strikethrough` |
| `{@s2}`, `{@strikeDouble}` | `strikethrough`, and `textStyle` of ``MarkupTextStyle/doubleStrikethrough`` |
| `{@u}`, `{@underline}` | `textStyle` of ``MarkupTextStyle/underline`` |
| `{@u2}`, `{@underlineDouble}` | `textStyle` of ``MarkupTextStyle/doubleUnderline`` |
| `{@sup}`, `{@sub}` | `textStyle` of ``MarkupTextStyle/superscript`` or ``MarkupTextStyle/subscript`` |
| `{@kbd}` | `textStyle` of ``MarkupTextStyle/keyboard`` |
| `{@code}` | `inlinePresentationIntent` of `code` |
| `{@note}` | `emphasized`, and `textStyle` of ``MarkupTextStyle/note`` |
| `{@comic}`, `{@comicH1}` to `{@comicH4}`, `{@comicNote}` | `textStyle` of ``MarkupTextStyle/comic``, with the heading or note style |
| `{@style text\|styles}` | `textStyle` for each of the semicolon-separated styles `small-caps`, `small`, `large`, `capitalize`, `dnd-font`, and `muted` |
| `{@font text\|font}` | `font` |
| `{@color text\|color}` | `color` |
| `{@highlight text\|`*color*`}` | `textStyle` of ``MarkupTextStyle/highlight``, and `highlightColor` |
| `{@tip text\|tooltip}`, `{@help text\|tooltip}` | `tooltip` |
| `{@footnote text\|footnote\|`*title*`}` | `footnote` |
| `{@homebrew `*new text*`\|`*old text*`}` | `homebrew`, displaying `[...]` when text was only removed |
| `{@unit amount\|singular\|`*plural*`}` | `unit`, displaying the plural when the amount is a number, or a variable filled in with one, greater than one |

### Labels

These tags stand for fixed text that introduces part of an action. The text is generated in the locale given when
parsing, emphasized, and marked with the `label` attribute.

| Tag | Display Text | Label |
| --- | --- | --- |
| `{@atk mw,rw}` | Melee or Ranged Weapon Attack: | ``MarkupLabel/attack(_:)`` |
| `{@atkr m,r}` | Melee or Ranged Attack Roll: | ``MarkupLabel/attackRoll(_:)`` |
| `{@actSave dex}` | Dexterity Saving Throw: | ``MarkupLabel/savingThrow(_:)`` |
| `{@actSaveSuccess}` | Success: | ``MarkupLabel/success`` |
| `{@actSaveFail}`, `{@actSaveFail 2}` | Failure:, Second Failure: | ``MarkupLabel/failure(ordinal:)`` |
| `{@actSaveFailBy 5}` | Failure by 5 or More: | ``MarkupLabel/failureBy(_:)`` |
| `{@actSaveSuccessOrFail}` | Failure or Success: | ``MarkupLabel/failureOrSuccess`` |
| `{@actTrigger}` | Trigger: | ``MarkupLabel/trigger`` |
| `{@actResponse}` | Response: | ``MarkupLabel/response`` |
| `{@h}` | Hit: | ``MarkupLabel/hit`` |
| `{@m}` | Miss: | ``MarkupLabel/miss`` |
| `{@hom}` | Hit or Miss: | ``MarkupLabel/hitOrMiss`` |

The codes of an attack are comma-separated groups of letters. Each group combines a kind of attack, from `m` for
melee, `r` for ranged, `g` for magical, and `a` for area, with a means, from `w` for weapon, `s` for spell, and `p`
for power.

### Difficulty Classes and Dice

These tags set the `difficultyClass` or `roll` attribute. The dice of `{@dice}`, `{@autodice}` and `{@damage}` are
given as ``MarkupDice``: a ``Dice`` notation, alternatives separated by semicolons of which the roller chooses one, or
a template that is not a notation until it has been filled in. A modifier is given as ``AbilityModifier``: a whole
number, or special rules holding such a template. Dice that increase with level are given as
``MarkupLeveledDice``, with the levels listed as `1,3,5` or as a range such as `3-9`.

| Tag | Display Text | Value |
| --- | --- | --- |
| `{@dc 13\|`*text*`}` | DC 13 | ``MarkupDifficultyClass/value(_:)`` |
| `{@dcYourSpellSave `*text*`}` | your spell save DC | ``MarkupDifficultyClass/spellSave`` |
| `{@dice 1d6+2\|`*text*`\|`*name*`}` | 1d6+2 | ``MarkupRoll/dice(_:name:)`` |
| `{@autodice 1d6+2\|`*text*`\|`*name*`}` | 1d6+2 | ``MarkupRoll/autoDice(_:name:)`` |
| `{@damage 2d6+3\|`*text*`\|`*name*`\|`*type*`}` | 2d6+3 | ``MarkupRoll/damage(_:name:type:)`` |
| `{@d20 3\|`*text*`\|`*name*`}` | +3 | ``MarkupRoll/d20(_:name:)`` |
| `{@hit 5\|`*text*`\|`*name*`}` | +5 | ``MarkupRoll/hit(_:name:)`` |
| `{@initiative 2\|`*text*`}` | +2 | ``MarkupRoll/initiative(_:)`` |
| `{@chance 25\|`*text*`\|`*name*`\|`*success*`\|`*failure*`}` | 25 percent | ``MarkupRoll/chance(_:name:success:failure:)`` |
| `{@coinflip `*text*`\|`*name*`\|`*success*`\|`*failure*`}` | flip a coin | ``MarkupRoll/coinFlip(name:success:failure:)`` |
| `{@recharge `*5*`\|`*m*`}` | (Recharge 5–6) | ``MarkupRoll/recharge(_:)`` |
| `{@ability str 20\|`*text*`\|`*name*`}` | 20 (+5) | ``MarkupRoll/abilityCheck(ability:score:name:)`` |
| `{@savingThrow str 5\|`*text*`\|`*name*`}` | +5 | ``MarkupRoll/savingThrow(ability:modifier:name:)`` |
| `{@skillCheck animal_handling 5\|`*text*`\|`*name*`}` | +5 | ``MarkupRoll/skillCheck(skill:modifier:name:)`` |
| `{@scaledice 2d6\|1,3,5\|1d6\|`*mode*`\|`*text*`}` | 1d6 | ``MarkupRoll/leveledDice(_:)`` |
| `{@scaledamage 2d6\|1,3,5\|1d6\|`*mode*`\|`*text*`}` | 1d6 | ``MarkupRoll/leveledDamage(_:)`` |
| `{@hitYourSpellAttack `*text*`}` | your spell attack modifier | ``MarkupRoll/spellAttack`` |

``MarkupRoll/hitPoints(_:given:)`` has no tag: the format style of ``HitPoints`` sets it on the dice of a creature's hit
points.

In the display text of a dice expression, alternatives separated by semicolons are joined with a slash, a prompt for
a number is shown as `(𝑛)`, and the variables `summonSpellLevel` and `summonClassLevel` are described in words.

### Links

`{@link text|`*url*`}` sets the standard `link` attribute, using the text as the URL when none is given, and assuming
`http` when the URL has no scheme. The other tags that link somewhere set the `reference` attribute:

| Tag | Reference |
| --- | --- |
| `{@filter text\|page\|`*filter=value*`\|`...`}` | ``MarkupReference/filter(page:filters:)`` |
| `{@5etools text\|page\|`*hash*`}` | ``MarkupReference/page(path:hash:)`` |
| `{@5etoolsImg text\|path}` | ``MarkupReference/image(path:)`` |
| `{@5etoolsAudio text\|path}` | ``MarkupReference/audio(path:)`` |
| `{@loader text\|path\|`*mode*`}` | ``MarkupReference/loader(path:mode:)`` |
| `{@book text\|id\|`*chapter*`\|`*section*`\|`*index*`}` | ``MarkupReference/book(id:chapter:section:index:)`` |
| `{@adventure text\|id\|`*chapter*`\|`*section*`\|`*index*`}` | ``MarkupReference/adventure(id:chapter:section:index:)`` |
| `{@area name\|id\|`*flags*`}` | ``MarkupReference/area(id:)``, displaying "area" before the name, capitalized with the flag `u`, or omitted with the flag `x` |

### Content

Most tags refer to content by its name and source, with optional display text to use instead of the name:

```
{@spell fireball|XPHB|a ball of fire}
```

These set the `reference` attribute to ``MarkupReference/content(_:name:source:)``, with the ``Entity`` that the tag
refers to. The name of the tag is usually the name of the entity: `action`, `background`, `backgroundFluff`, `boon`,
`classFluff`, `condition`, `creature`, `creatureFluff`, `cult`, `deck`, `disease`, `facility`, `feat`, `hazard`, `item`,
`itemFluff`, `itemMastery`, `itemProperty`, `language`, `object`, `psionic`, `recipe`, `recipeFluff`, `reward`, `sense`,
`skill`, `spell`, `spellFluff`, `status`, `table`, `trap`, and `vehicle`. For a few tags it differs:

| Tag | Entity |
| --- | --- |
| `{@charoption}` | `characterOption` |
| `{@cite}` | `citation` |
| `{@crochet}` | `crochetPattern` |
| `{@crochetFluff}` | `crochetPatternFluff` |
| `{@legroup}` | `legendaryGroup` |
| `{@optfeature}` | `optionalFeature` |
| `{@race}` | `species` |
| `{@raceFluff}` | `speciesFluff` |
| `{@variantrule}` | `rule` |
| `{@vehupgrade}` | `vehicleUpgrade` |

Content that takes more than a name and source to identify has a reference of its own:

| Tag | Reference |
| --- | --- |
| `{@card name\|set\|`*source*`\|`*text*`}` | ``MarkupReference/card(name:set:source:)`` |
| `{@deity name\|`*pantheon*`\|`*source*`\|`*text*`}` | ``MarkupReference/deity(name:pantheon:source:)`` |
| `{@class name\|`*source*`\|`*text*`\|`*subclass*`\|`*subclass source*`\|`*feature*`}` | ``MarkupReference/characterClass(name:source:subclassName:subclassSource:feature:)`` |
| `{@subclass name\|class\|`*class source*`\|`*source*`\|`*text*`}` | ``MarkupReference/subclass(name:className:classSource:source:)`` |
| `{@subclassFluff name\|class\|`*class source*`\|`*source*`\|`*text*`}` | ``MarkupReference/subclassFluff(name:className:classSource:source:)`` |
| `{@classFeature name\|class\|`*class source*`\|level\|`*source*`\|`*text*`}` | ``MarkupReference/classFeature(name:className:classSource:level:source:)`` |
| `{@subclassFeature name\|class\|`*class source*`\|subclass\|`*subclass source*`\|level\|`*source*`\|`*text*`}` | ``MarkupReference/subclassFeature(name:className:classSource:subclassName:subclassSource:level:source:)`` |
| `{@quickref name\|`*source*`\|`*chapter*`\|`*header*`\|`*text*`}` | ``MarkupReference/quickReference(name:source:chapter:header:)`` |

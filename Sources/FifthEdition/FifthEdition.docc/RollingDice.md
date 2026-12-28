# Rolling Dice

Make dice notations, roll them, and fill in the numbers that aren't known until somebody does.

## Overview

A ``Dice`` holds a dice notation such as `2d6 + 4`. The same value can be parsed from text, rolled, averaged, compared,
and formatted, and covers everything the books print: products, rounding, and numbers that depend on who is rolling.

A ``Die`` is one kind of die, such as ``Die/d6``. Both are ``Rollable``.

## Making a Notation

Combine dice and numbers with operators, in the same way as the notation is written:

```swift
let damage: Dice = 2 * .d6 + 4
// 2d6 + 4

let fireball: Dice = 8 * .d6
// 8d6

let sneakAttack: Dice = .d8 + 3 * .d6 + 5
// 1d8 + 3d6 + 5
```

A single die with nothing added is `.dice(.d6)`. Multiplying a die by a number gives the number of dice to roll. To roll
once and multiply the result, multiply a notation instead:

```swift
let gold: Dice = 2 * .d6 * 10
// 2d6 × 10

let doubled: Dice = .dice(.d6) * 2
// 1d6 × 2
```

The same difference applies to two dice. A die multiplied by a die rolls the first to decide how many of the second to
roll, while a notation multiplied by a die rolls each once, and multiplies the results:

```swift
let swarm: Dice = .d4 * .d6
// (1d4)d6

let product: Dice = .dice(.d4) * .d6
// 1d4 × 1d6
```

When the modifier is a value that may be negative, ``Dice/init(_:count:modifier:)`` chooses the operator, and leaves out
a modifier of zero:

```swift
let attack = Dice(.d20, modifier: -2)
// 1d20 - 2
```

A result is rounded to a whole number once, at the end, so halving damage needs nothing more than `/ 2`. To round up
instead, or to round one part of a notation before the rest is applied, use ``Dice/function(_:_:)``:

```swift
let half: Dice = 2 * .d8 / 2
// 2d8 ÷ 2

let halfRoundedUp: Dice = .function(.ceiling, 2 * .d8 / 2)
// ceil(2d8 ÷ 2)
```

The function rounds what is rolled, not the average, so `ceil(1d10)` is the same as `1d10`, with an average of 5.

A die that isn't one of the usual ones is made with ``Die/init(sides:)``:

```swift
let oddDie = Die(sides: 7)
// Optional, because no die has fewer than one side.
```

> Note: Two notations are equal when they are written the same way, not when they roll the same. `.d6 + 4` isn't equal
> to `4 + .d6`.

## Parsing Text

Use ``Dice/init(string:)`` for text that somebody typed. It returns `nil` when any of the text isn't part of the
notation:

```swift
if let dice = Dice(string: text) {
    result = dice.roll()
} else {
    message = "\(text) isn't something that can be rolled."
}
```

The documentation of ``Dice`` describes the whole format. A string literal is parsed in the same way, which is
convenient for a notation that is known to be valid, such as in a preview. A mistake in one is a fatal error when it
runs, while a mistake with operators is found by the compiler:

```swift
let dice: Dice = "2d6 + 4"
```

## Rolling

Everything that is ``Rollable`` can be rolled, and knows its average and the range of its possible results:

```swift
let dice: Dice = 2 * .d6 + 4
dice.roll()     // Somewhere in 6...16.
dice.average    // 11
dice.range      // 6...16

Die.d20.roll()  // Somewhere in 1...20.
```

Give ``Rollable/roll(using:)`` a generator to choose where the luck comes from, such as in a test:

```swift
struct LoadedRandomNumberGenerator: RandomNumberGenerator {
    mutating func next() -> UInt64 { .max }
}

var generator = LoadedRandomNumberGenerator()
dice.roll(using: &generator)
// 16
```

### Averages

The average is worked out for the whole notation, and rounded down once at the end. This is how the books arrive at the
number printed before a notation. Adding up averages that have already been rounded gives a different answer:

```swift
let dice: Dice = .d8 + .d6
dice.average
// 8

Die.d8.average + Die.d6.average
// 7
```

Rounding down takes a negative average further from zero, so the average of `-1d6` is -4.

### Comparing Dice

Notations are ordered by their exact average, before it is rounded, so sorting them puts the weakest first:

```swift
let dice: [Dice] = [2 * .d6, .d4 + 4, .dice(.d10)]
dice.sorted()
// 1d10, 1d4 + 4, 2d6
```

## Keeping and Dropping Dice

To roll more dice than are counted, give ``Dice/dice(_:count:selection:)`` a ``Dice/Selection``. Its `count` is the
number of dice rolled:

```swift
let advantage: Dice = .dice(.d20, count: 2, selection: .keepHighest(1)) + 5
// 2d20kh1 + 5

let disadvantage: Dice = .dice(.d20, count: 2, selection: .keepLowest(1)) + 5
// 2d20kl1 + 5

let abilityScore: Dice = .dice(.d6, count: 4, selection: .dropLowest(1))
// 4d6dl1
```

## Filling In Variables

Some notations depend on who is rolling, such as one that adds a Proficiency Bonus. ``Dice/variables`` has what a
notation needs, and ``Dice/resolving(_:)`` replaces each ``Dice/Variable`` with its value:

```swift
let dice: Dice = "(summonSpellLevel - 4)d4 + PB"
dice.variables
// summonSpellLevel and proficiencyBonus

let resolved = dice.resolving([.summonSpellLevel: 6, .proficiencyBonus: 3])
resolved.formatted()
// "(6 - 4)d4 + 3"

resolved.average
// 8
```

Variables that aren't given a value stay in place, so a notation can be resolved a little at a time.
``Creature/diceVariables`` has the values that a creature knows.

> Important: A variable that is never given a value counts as zero, which can leave a notation with a negative number of
> dice. Check that ``Dice/variables`` is empty before showing a result.

### Asking for a Number

``Dice/Variable/prompt(_:)`` is a number that only the person rolling can give. Its ``Dice/Prompt`` has the title to ask
with, and the number to begin from. The limits are for you to apply, since ``Dice/resolving(_:)`` accepts any value:

```swift
let targets = Dice.Prompt(title: "Targets", defaultValue: 1, minimum: 1, maximum: 6)
let dice: Dice = 10 * .variable(.prompt(targets))

var values: [Dice.Variable: Int] = [:]
for case let .prompt(prompt) in dice.variables {
    let answer = ask(prompt.title, startingAt: prompt.defaultValue)
    values[.prompt(prompt)] = min(max(answer, prompt.minimum ?? .min), prompt.maximum ?? .max)
}

dice.resolving(values).roll()
```

A prompt that isn't answered counts as its default value, or zero if it has none.

## Formatting Dice

Dice are formatted like any other value, as described in <doc:Formatting>. To make the text something that can be
rolled, say what the roll is for:

```swift
let damage: Dice = 2 * .d6 + 4
damage.formatted()
// "2d6 + 4"

let roll = MarkupRoll.damage(.dice(damage), name: nil, type: "fire")
damage.formatted(.dice(roll: roll).attributed)
// "2d6 + 4", with the roll as an attribute.
```

## Rolling from a Stat Block

The text of a stat block marks what can be rolled with a ``MarkupRoll``, which might be damage, an attack, or a saving
throw. ``Creature/dice(for:)`` turns one into the dice to roll, and fills in the variables that the creature has values
for:

```swift
if let dice = creature.dice(for: .hit(5, name: nil)) {
    dice.roll()
    // 1d20 + 5
}
```

It returns `nil` when there is no single notation to roll:

- ``MarkupDice/alternatives(_:)`` has several notations, and the person rolling has to choose one.
- ``MarkupDice/template(_:)`` has a notation that hasn't been filled in.
- ``MarkupLeveledDice`` depends on a level, such as that of a spell slot.
- ``AbilityModifier/special(_:)`` is a modifier that isn't a number.

For dice that depend on a level, begin with the ``MarkupLeveledDice/base`` and add the
``MarkupLeveledDice/increment`` for each step above the lowest level:

```swift
let steps = leveled.levels.sorted().firstIndex(of: level) ?? 0
if case let .dice(base) = leveled.base {
    let dice = (0..<steps).reduce(base) { dice, _ in dice + leveled.increment }
}
```

//
//  MarkupParser.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/12/26.
//

import Foundation

private typealias Attributes = AttributeScopes.FifthEditionAttributes

/// Parser of inline `{@tag ...}` markup.
struct MarkupParser {
    /// Locale of the text generated for tags.
    var locale: Locale

    /// Part of a string split by its top-level tags.
    enum Part: Equatable {
        case text(String)
        case tag(name: String, text: String)
        case variable(String)
    }

    /// Splits a string into its top-level tags, and the text between them.
    ///
    /// A tag or variable ends at the closing brace matching its opening `{@` or `{=`, so the text of a tag may
    /// itself contain tags. One that is never closed is returned as text. The name of a tag omits the `@`.
    static func split(_ string: String) -> [Part] {
        var parts: [Part] = []
        var current = ""
        var depth = 0

        let characters = Array(string)
        var index = 0
        while index < characters.count {
            let character = characters[index]
            let next = index + 1 < characters.count ? characters[index + 1] : nil

            if character == "{", next == "@" || next == "=" {
                if depth == 0, !current.isEmpty {
                    parts.append(.text(current))
                    current = ""
                }
                depth += 1
                current.append(character)
            } else if character == "}", depth > 0 {
                current.append(character)
                depth -= 1
                if depth == 0 {
                    let body = current.dropFirst(2).dropLast()
                    if current.hasPrefix("{=") {
                        parts.append(.variable(String(body)))
                    } else if let space = body.firstIndex(of: " ") {
                        parts.append(.tag(name: String(body[..<space]),
                                          text: String(body[body.index(after: space)...])))
                    } else {
                        parts.append(.tag(name: String(body), text: ""))
                    }
                    current = ""
                }
            } else {
                current.append(character)
            }

            index += 1
        }

        if !current.isEmpty {
            parts.append(.text(current))
        }
        return parts
    }

    /// Splits the text of a tag into its arguments, which are separated by pipes outside of any nested tag.
    static func splitArguments(_ string: String) -> [String] {
        var arguments: [String] = []
        var current = ""
        var depth = 0

        var previous: Character?
        for character in string {
            if character == "{" {
                depth += 1
                current.append(character)
            } else if character == "}" {
                if depth > 0 {
                    depth -= 1
                }
                current.append(character)
            } else if character == "|", depth == 0, previous != "\\" {
                arguments.append(current)
                current = ""
            } else {
                current.append(character)
            }
            previous = character
        }

        arguments.append(current)
        return arguments
    }

    /// Parses a string containing markup, applying the attributes to all of its text.
    func parse(_ string: String, attributes: AttributeContainer) throws -> AttributedString {
        var result = AttributedString()
        for part in Self.split(string) {
            switch part {
            case let .text(text):
                result += AttributedString(text, attributes: attributes)
            case let .variable(name):
                var attributes = attributes
                attributes[Attributes.VariableAttribute.self] = name
                result += AttributedString("{=\(name)}", attributes: attributes)
            case let .tag(name, text):
                result += try parseTag(name, text: text, attributes: attributes)
            }
        }
        return result
    }

    /// Arguments of a tag.
    private struct Arguments {
        var values: [String]

        init(_ text: String) {
            values = MarkupParser.splitArguments(text)
        }

        /// Returns the argument as written, or `nil` if missing or empty.
        func raw(_ index: Int) -> String? {
            guard index < values.count, !values[index].isEmpty else { return nil }
            return values[index]
        }

        /// Returns the argument with whitespace trimmed, or `nil` if missing or empty.
        subscript(index: Int) -> String? {
            guard index < values.count else { return nil }
            let value = values[index].trimmingCharacters(in: .whitespaces)
            return value.isEmpty ? nil : value
        }

        func int(_ index: Int) -> Int? {
            self[index].flatMap { Int($0) }
        }
    }

    private func parseTag(_ tag: String,
                          text: String,
                          attributes: AttributeContainer)
        throws -> AttributedString
    {
        var attributes = attributes
        let arguments = Arguments(text)

        // Parses the markup of the display text using the attributes.
        func display(_ text: String?) throws -> AttributedString {
            try parse(text ?? "", attributes: attributes)
        }

        func style(_ style: MarkupTextStyle) {
            attributes[Attributes.TextStyleAttribute.self] =
                (attributes[Attributes.TextStyleAttribute.self] ?? []).union(style)
        }

        func intent(_ intent: InlinePresentationIntent) {
            attributes.inlinePresentationIntent = (attributes.inlinePresentationIntent ?? []).union(intent)
        }

        func reference(_ reference: MarkupReference, _ text: String?) throws -> AttributedString {
            attributes[Attributes.ReferenceAttribute.self] = reference
            return try display(text)
        }

        func roll(_ roll: MarkupRoll, _ text: String?) throws -> AttributedString {
            attributes[Attributes.RollAttribute.self] = roll
            return try display(text)
        }

        func label(_ label: MarkupLabel, _ text: String, suffix: String = "") -> AttributedString {
            let suffix = AttributedString(suffix, attributes: attributes)
            attributes[Attributes.LabelAttribute.self] = label
            intent(.emphasized)
            return AttributedString(text, attributes: attributes) + suffix
        }

        switch tag {
        // Text styles.
        case "b", "bold":
            intent(.stronglyEmphasized)
            return try display(text)
        case "i", "italic":
            intent(.emphasized)
            return try display(text)
        case "s", "strike":
            intent(.strikethrough)
            return try display(text)
        case "s2", "strikeDouble":
            intent(.strikethrough)
            style(.doubleStrikethrough)
            return try display(text)
        case "u", "underline":
            style(.underline)
            return try display(text)
        case "u2", "underlineDouble":
            style(.doubleUnderline)
            return try display(text)
        case "sup":
            style(.superscript)
            return try display(text)
        case "sub":
            style(.subscript)
            return try display(text)
        case "kbd":
            style(.keyboard)
            return try display(text)
        case "code":
            intent(.code)
            return try display(text)
        case "note":
            intent(.emphasized)
            style(.note)
            return try display(text)
        case "comic":
            style(.comic)
            return try display(text)
        case "comicH1":
            style([.comic, .comicHeading1])
            return try display(text)
        case "comicH2":
            style([.comic, .comicHeading2])
            return try display(text)
        case "comicH3":
            style([.comic, .comicHeading3])
            return try display(text)
        case "comicH4":
            style([.comic, .comicHeading4])
            return try display(text)
        case "comicNote":
            style([.comic, .comicNote])
            return try display(text)
        case "style":
            for id in (arguments.raw(1) ?? "").split(separator: ";") {
                switch id.trimmingCharacters(in: .whitespaces) {
                case "small-caps": style(.smallCaps)
                case "small": style(.small)
                case "large": style(.large)
                case "capitalize": style(.capitalize)
                case "dnd-font": style(.dndFont)
                case "muted": style(.muted)
                default: break
                }
            }
            return try display(arguments.raw(0))
        case "font":
            attributes[Attributes.FontAttribute.self] = arguments[1]
            return try display(arguments.raw(0))
        case "color":
            attributes[Attributes.ColorAttribute.self] = arguments[1].map(Self.colorValue)
            return try display(arguments.raw(0))
        case "highlight":
            style(.highlight)
            attributes[Attributes.HighlightColorAttribute.self] = arguments[1].map(Self.colorValue)
            return try display(arguments.raw(0))
        case "help", "tip":
            attributes[Attributes.TooltipAttribute.self] = arguments.raw(1)
            return try display(arguments.raw(0))
        case "footnote":
            attributes[Attributes.FootnoteAttribute.self] = MarkupFootnote(text: arguments.raw(1) ?? "",
                                                                           title: arguments.raw(2))
            return try display(arguments.raw(0))
        case "homebrew":
            attributes[Attributes.HomebrewAttribute.self] = MarkupHomebrew(replacing: arguments.raw(1))
            return try display(arguments.raw(0) ?? "[...]")
        case "unit":
            let unit = MarkupUnit(amount: arguments.raw(0) ?? "",
                                  singular: arguments.raw(1) ?? "",
                                  plural: arguments.raw(2))
            attributes[Attributes.UnitAttribute.self] = unit
            let isPlural = Double(unit.amount.trimmingCharacters(in: .whitespaces)).map { $0 > 1 } ?? false
            return try display(isPlural ? unit.plural ?? unit.singular + "s" : unit.singular)
        // Labels.
        case "atk":
            return label(.attack(text), attackText(text, isRoll: false))
        case "atkr":
            return label(.attackRoll(text), attackText(text, isRoll: true))
        case "actSave":
            return label(.savingThrow(text), savingThrowText(text))
        case "actSaveSuccess":
            return label(.success, String(localized: "Success:", locale: locale))
        case "actSaveFail":
            let ordinal = arguments[0]
            guard let ordinal else {
                return label(.failure(ordinal: nil), String(localized: "Failure:", locale: locale))
            }
            return label(.failure(ordinal: ordinal), failureText(ordinal))
        case "actSaveFailBy":
            let amount = arguments[0] ?? ""
            return label(.failureBy(amount), String(localized: "Failure by \(amount) or More:", locale: locale))
        case "actSaveSuccessOrFail":
            return label(.failureOrSuccess, String(localized: "Failure or Success:", locale: locale))
        case "actTrigger":
            return label(.trigger, String(localized: "Trigger:", locale: locale))
        case "actResponse":
            return label(.response,
                         text.contains("d")
                             ? String(localized: "Response\u{2014}", locale: locale)
                             : String(localized: "Response:", locale: locale))
        case "h":
            return label(.hit, String(localized: "Hit:", locale: locale), suffix: " ")
        case "m":
            return label(.miss, String(localized: "Miss:", locale: locale), suffix: " ")
        case "hom":
            return label(.hitOrMiss, String(localized: "Hit or Miss:", locale: locale), suffix: " ")
        // Difficulty classes.
        case "dc":
            let value = arguments[0] ?? ""
            attributes[Attributes.DifficultyClassAttribute.self] = .value(value)
            return try AttributedString(String(localized: "DC ", locale: locale), attributes: attributes)
                + display(arguments.raw(1) ?? value)
        case "dcYourSpellSave":
            attributes[Attributes.DifficultyClassAttribute.self] = .spellSave
            return try display(arguments.raw(0) ?? String(localized: "your spell save DC", locale: locale))
        // Dice.
        case "dice":
            let expression = arguments.raw(0) ?? ""
            return try roll(.dice(expression, name: arguments.raw(2)), diceText(expression, arguments.raw(1)))
        case "autodice":
            let expression = arguments.raw(0) ?? ""
            return try roll(.autoDice(expression, name: arguments.raw(2)), diceText(expression, arguments.raw(1)))
        case "damage":
            let expression = arguments.raw(0) ?? ""
            return try roll(.damage(expression, name: arguments.raw(2), type: arguments.raw(3)),
                            diceText(expression, arguments.raw(1)))
        case "d20":
            let modifier = arguments.raw(0) ?? ""
            return try roll(.d20(modifier, name: arguments.raw(2)),
                            substitutingVariables(in: arguments.raw(1)) ?? modifierText(modifier))
        case "hit":
            let modifier = arguments.raw(0) ?? ""
            return try roll(.hit(modifier, name: arguments.raw(2)),
                            substitutingVariables(in: arguments.raw(1)) ?? modifierText(modifier))
        case "initiative":
            let modifier = arguments.raw(0) ?? ""
            return try roll(.initiative(modifier),
                            substitutingVariables(in: arguments.raw(1)) ?? modifierText(modifier))
        case "chance":
            let percent = arguments.raw(0) ?? ""
            return try roll(.chance(percent,
                                    name: arguments.raw(2),
                                    success: arguments.raw(3),
                                    failure: arguments.raw(4)),
                            arguments.raw(1) ?? String(localized: "\(percent) percent", locale: locale))
        case "coinflip":
            return try roll(.coinFlip(name: arguments.raw(1), success: arguments.raw(2), failure: arguments.raw(3)),
                            arguments.raw(0) ?? String(localized: "flip a coin", locale: locale))
        case "recharge":
            let value: Int? = if let text = arguments[0] {
                Int(text)
            } else {
                6
            }
            let range = value.map { $0 < 6 ? "\($0)\u{2013}6" : "\($0)" } ?? "?"
            let isMinimal = arguments[1]?.contains("m") ?? false
            return try roll(.recharge(value),
                            isMinimal
                                ? String(localized: "Recharge \(range)", locale: locale)
                                : String(localized: "(Recharge \(range))", locale: locale))
        case "ability":
            let (ability, score) = Self.splitFirstWord(arguments.raw(0) ?? "")
            let value = Int(score) ?? 0
            let modifier = Int((Double(value - 10) / 2).rounded(.down))
            return try roll(.abilityCheck(ability: ability.lowercased(), score: score, name: arguments.raw(2)),
                            arguments.raw(1)
                                ?? String(
                                    localized: "\(value)\u{A0}(\(modifierText(String(modifier))))",
                                    locale: locale,
                                ))
        case "savingThrow":
            let (ability, modifier) = Self.splitFirstWord(arguments.raw(0) ?? "")
            return try roll(
                .savingThrow(ability: ability.lowercased(), modifier: modifier, name: arguments.raw(2)),
                arguments.raw(1) ?? (Int(modifier) != nil ? modifierText(modifier) : modifier),
            )
        case "skillCheck":
            let (skill, modifier) = Self.splitFirstWord(arguments.raw(0) ?? "")
            return try roll(
                .skillCheck(skill: skill.replacing("_", with: " "), modifier: modifier, name: arguments.raw(2)),
                arguments.raw(1) ?? (Int(modifier) != nil ? modifierText(modifier) : modifier),
            )
        case "scaledice":
            return try roll(.scaledDice(arguments.raw(0) ?? "",
                                        progression: arguments.raw(1),
                                        increment: arguments.raw(2),
                                        mode: arguments.raw(3)),
                            arguments.raw(4) ?? arguments.raw(2))
        case "scaledamage":
            return try roll(.scaledDamage(arguments.raw(0) ?? "",
                                          progression: arguments.raw(1),
                                          increment: arguments.raw(2),
                                          mode: arguments.raw(3)),
                            arguments.raw(4) ?? arguments.raw(2))
        case "hitYourSpellAttack":
            return try roll(.spellAttack,
                            arguments.raw(0) ?? String(localized: "your spell attack modifier", locale: locale))
        // Links.
        case "link":
            var url = arguments[1] ?? arguments[0] ?? ""
            if !Self.hasScheme(url) {
                url = "http://\(url)"
            }
            attributes.link = URL(string: url)
            return try display(arguments.raw(0))
        case "filter":
            return try reference(.filter(page: arguments[1], filters: Array(arguments.values.dropFirst(2))),
                                 arguments.raw(0))
        case "5etools":
            return try reference(.page(path: arguments[1], hash: arguments[2]), arguments.raw(0))
        case "5etoolsImg":
            return try reference(.image(path: arguments[1]), arguments.raw(0))
        case "5etoolsAudio":
            return try reference(.audio(path: arguments[1]), arguments.raw(0))
        case "loader":
            return try reference(.loader(path: arguments[1], mode: arguments[2]), arguments.raw(0))
        case "book":
            return try reference(.book(id: arguments[1],
                                       chapter: arguments.int(2),
                                       section: arguments[3],
                                       index: arguments.int(4)),
                                 arguments[0])
        case "adventure":
            return try reference(.adventure(id: arguments[1],
                                            chapter: arguments.int(2),
                                            section: arguments[3],
                                            index: arguments.int(4)),
                                 arguments[0])
        case "area":
            let flags = arguments[2] ?? ""
            let name = arguments.raw(0) ?? ""
            let areaText = if flags.contains("x") {
                name
            } else if flags.contains("u") {
                String(localized: "Area \(name)", locale: locale)
            } else {
                String(localized: "area \(name)", locale: locale)
            }
            return try reference(.area(id: arguments[1]), areaText)
        // Content.
        case "card":
            return try reference(.card(name: arguments[0] ?? "", set: arguments[1], source: arguments[2]),
                                 arguments[3] ?? arguments[0])
        case "deity":
            return try reference(.deity(name: arguments[0] ?? "", pantheon: arguments[1], source: arguments[2]),
                                 arguments[3] ?? arguments[0])
        case "class":
            return try reference(.characterClass(name: arguments[0] ?? "",
                                                 source: arguments[1],
                                                 subclassName: arguments[3],
                                                 subclassSource: arguments[4],
                                                 feature: arguments[5]),
                                 arguments[2] ?? arguments[0])
        case "subclass":
            return try reference(.subclass(name: arguments[0] ?? "",
                                           className: arguments[1],
                                           classSource: arguments[2],
                                           source: arguments[3]),
                                 arguments[4] ?? arguments[0])
        case "subclassFluff":
            return try reference(.subclassFluff(name: arguments[0] ?? "",
                                                className: arguments[1],
                                                classSource: arguments[2],
                                                source: arguments[3]),
                                 arguments[4] ?? arguments[0])
        case "classFeature":
            return try reference(.classFeature(name: arguments[0] ?? "",
                                               className: arguments[1],
                                               classSource: arguments[2],
                                               level: arguments.int(3),
                                               source: arguments[4]),
                                 arguments[5] ?? arguments[0])
        case "subclassFeature":
            return try reference(.subclassFeature(name: arguments[0] ?? "",
                                                  className: arguments[1],
                                                  classSource: arguments[2],
                                                  subclassName: arguments[3],
                                                  subclassSource: arguments[4],
                                                  level: arguments.int(5),
                                                  source: arguments[6]),
                                 arguments[7] ?? arguments[0])
        case "quickref":
            return try reference(.quickReference(name: arguments[0] ?? "",
                                                 source: arguments[1],
                                                 chapter: arguments.int(2),
                                                 header: arguments[3]),
                                 arguments[4] ?? arguments[0])
        default:
            guard let kind = MarkupReference.Kind(rawValue: tag) else {
                throw MarkupError.unknownTag(tag)
            }
            return try reference(.content(kind, name: arguments[0] ?? "", source: arguments[1]),
                                 arguments[2] ?? arguments[0])
        }
    }

    /// Returns the color with any leading `#` removed.
    private static func colorValue(_ color: String) -> String {
        color.hasPrefix("#") ? String(color.dropFirst()) : color
    }

    /// Returns the first word of the string, and the remainder.
    private static func splitFirstWord(_ string: String) -> (String, String) {
        let words = string.split(separator: " ", omittingEmptySubsequences: true)
        return (words.first.map(String.init) ?? "", words.dropFirst().joined(separator: " "))
    }

    /// Returns whether the URL begins with a scheme, such as `https:` or `mailto:`.
    private static func hasScheme(_ url: String) -> Bool {
        guard let colon = url.firstIndex(of: ":"), colon != url.startIndex else { return false }
        return url[..<colon].allSatisfy { $0.isASCII && $0.isLetter }
    }

    /// Returns the text with each `#$prompt_number...$#` prompt replaced by a placeholder.
    private static func replacingPrompts(in text: String) -> String {
        var result = ""
        var remainder = text[...]
        while let start = remainder.firstRange(of: "#$prompt_number"),
              let end = remainder[start.upperBound...].firstRange(of: "$#")
        {
            result += remainder[..<start.lowerBound]
            result += "(𝑛)"
            remainder = remainder[end.upperBound...]
        }
        result += remainder
        return result
    }

    /// Returns the display text for an attack, given comma-separated groups of attack type codes.
    private func attackText(_ codes: String, isRoll: Bool) -> String {
        var groups = codes.lowercased().split(separator: ",")
            .map { Array($0.trimmingCharacters(in: .whitespaces)) }
            .filter { !$0.isEmpty }

        // Codes shared with the last group are only spelled out there, e.g. "Melee or Ranged Weapon Attack".
        if var seen = groups.last.map({ Set($0) }) {
            for index in groups.indices.dropLast().reversed() {
                groups[index] = groups[index].filter { seen.insert($0).inserted }
            }
        }

        let kinds = groups.compactMap { group -> String? in
            let type: String? = if group.contains("m") {
                String(localized: "Melee", locale: locale)
            } else if group.contains("r") {
                String(localized: "Ranged", locale: locale)
            } else if group.contains("g") {
                String(localized: "Magical", locale: locale)
            } else if group.contains("a") {
                String(localized: "Area", locale: locale)
            } else {
                nil
            }
            let method: String? = if group.contains("w") {
                String(localized: "Weapon", locale: locale)
            } else if group.contains("s") {
                String(localized: "Spell", locale: locale)
            } else if group.contains("p") {
                String(localized: "Power", locale: locale)
            } else {
                nil
            }

            return switch (type, method) {
            case let (type?, method?): String(localized: "\(type) \(method)", locale: locale)
            case let (type?, nil): type
            case let (nil, method?): method
            case (nil, nil): nil
            }
        }

        guard !kinds.isEmpty else {
            return isRoll
                ? String(localized: "Attack Roll:", locale: locale)
                : String(localized: "Attack:", locale: locale)
        }

        let kind = kinds.formatted(.list(type: .or).locale(locale))
        return isRoll
            ? String(localized: "\(kind) Attack Roll:", locale: locale)
            : String(localized: "\(kind) Attack:", locale: locale)
    }

    /// Returns the display text for a saving throw, given the abbreviation of its ability.
    private func savingThrowText(_ abbreviation: String) -> String {
        switch SavingThrow(abbreviation: abbreviation) {
        case .strength: String(localized: "Strength Saving Throw:", locale: locale)
        case .dexterity: String(localized: "Dexterity Saving Throw:", locale: locale)
        case .constitution: String(localized: "Constitution Saving Throw:", locale: locale)
        case .intelligence: String(localized: "Intelligence Saving Throw:", locale: locale)
        case .wisdom: String(localized: "Wisdom Saving Throw:", locale: locale)
        case .charisma: String(localized: "Charisma Saving Throw:", locale: locale)
        case nil: String(localized: "\(abbreviation) Saving Throw:", locale: locale)
        }
    }

    /// Returns the display text for the nth failure of a saving throw.
    private func failureText(_ ordinal: String) -> String {
        guard let value = Int(ordinal) else {
            return String(localized: "\(ordinal) Failure:", locale: locale)
        }

        // NumberFormatter can spell out cardinals, but not ordinals, so the usual ones are whole strings.
        switch value {
        case 1: return String(localized: "First Failure:", locale: locale)
        case 2: return String(localized: "Second Failure:", locale: locale)
        case 3: return String(localized: "Third Failure:", locale: locale)
        default:
            let formatter = NumberFormatter()
            formatter.numberStyle = .ordinal
            formatter.locale = locale
            let number = formatter.string(from: value as NSNumber) ?? ordinal
            return String(localized: "\(number) Failure:", locale: locale)
        }
    }

    /// Returns the display text for a modifier, giving a number its sign.
    private func modifierText(_ modifier: String) -> String {
        let trimmed = modifier.trimmingCharacters(in: .whitespaces)
        if let value = Int(trimmed) {
            return value.formatted(.number.sign(strategy: .always()).locale(locale))
        }
        return trimmed.hasPrefix("+") || trimmed.hasPrefix("-") ? modifier : "+\(modifier)"
    }

    /// Returns the display text for a dice expression.
    private func diceText(_ expression: String, _ displayText: String?) -> String {
        if let displayText = substitutingVariables(in: displayText) {
            return Self.replacingPrompts(in: displayText)
        }
        return Self.replacingPrompts(in: (substitutingVariables(in: expression) ?? "").replacing(";", with: "/"))
    }

    /// Returns the display text with the names of summoning variables replaced by their descriptions.
    private func substitutingVariables(in displayText: String?) -> String? {
        displayText?
            .replacing("summonSpellLevel", with: String(localized: "the spell's level", locale: locale))
            .replacing("summonClassLevel", with: String(localized: "your class level", locale: locale))
    }
}

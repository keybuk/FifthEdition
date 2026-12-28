//
//  MarkupParser.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/12/26.
//

import Foundation

/// FifthEdition attributes that tags set.
private typealias Attributes = AttributeScopes.FifthEditionAttributes

/// Foundation attributes that tags set.
private typealias FoundationAttributes = AttributeScopes.FoundationAttributes

/// Parser of inline markup, whose format is described in <doc:Markup>.
struct MarkupParser {
    /// Locale of the text generated for tags.
    var locale: Locale

    /// Ingredient whose amounts fill in the variables of the text, or `nil` to leave variables as written.
    var ingredient: Entry.Ingredient?

    /// Parses a string containing markup.
    /// - Parameters:
    ///   - string: String containing markup.
    ///   - attributes: Attributes applied to all of the text, on top of which each tag adds its own.
    /// - Returns: Display text of `string`, with attributes recording what each tag meant.
    /// - Throws: ``MarkupError`` if the markup uses a tag that is not known, or gives a tag a value that is not valid.
    func parse(_ string: String, attributes: AttributeContainer) throws(MarkupError) -> AttributedString {
        var result = AttributedString()
        for part in split(string) {
            switch part {
            case let .text(text):
                result += AttributedString(text, attributes: attributes)
            case let .variable(name):
                var attributes = attributes
                attributes[Attributes.VariableAttribute.self] = name
                if let note = originalAmountNote(name) {
                    attributes[Attributes.TooltipAttribute.self] = note
                }
                result += AttributedString(variableText(name) ?? "{=\(name)}", attributes: attributes)
            case let .tag(name, text):
                result += try parseTag(name, text: text, attributes: attributes)
            }
        }
        return result
    }

    /// Splits a string into its top-level tags, and the text between them.
    ///
    /// The text of a tag may itself contain tags, which are left within it. A tag or variable that is never closed is
    /// returned as text.
    ///
    /// - Parameter string: String containing markup.
    /// - Returns: Parts of `string` in order, omitting any text that would be empty.
    func split(_ string: String) -> [Part] {
        var parts: [Part] = []
        var start = string.startIndex
        for range in string.tagRanges() {
            if start < range.lowerBound {
                parts.append(.text(String(string[start..<range.lowerBound])))
            }

            // {=variable}, {@tag text} or {@tag}.
            let body = string[range].dropFirst(2).dropLast()
            if string[range].hasPrefix("{=") {
                parts.append(.variable(String(body)))
            } else if let space = body.firstIndex(of: " ") {
                parts.append(.tag(name: String(body[..<space]), text: String(body[body.index(after: space)...])))
            } else {
                parts.append(.tag(name: String(body), text: ""))
            }
            start = range.upperBound
        }

        if start < string.endIndex {
            parts.append(.text(String(string[start...])))
        }
        return parts
    }

    /// Parses a single tag.
    /// - Parameters:
    ///   - tag: Name of the tag.
    ///   - text: Text of the tag following its name, which holds its arguments.
    ///   - attributes: Attributes inherited from the surrounding text, on top of which the tag adds its own.
    /// - Returns: Display text of the tag, with attributes recording what the tag meant.
    /// - Throws: ``MarkupError`` if the tag, or one nested in its display text, is not known or has a value that is not
    ///   valid.
    private func parseTag(_ tag: String,
                          text: String,
                          attributes: AttributeContainer)
        throws(MarkupError) -> AttributedString
    {
        var attributes = attributes
        let arguments = Arguments(text)

        switch tag {
        // {@b text}
        case "b", "bold":
            attributes.formUnion(.stronglyEmphasized, for: FoundationAttributes.InlinePresentationIntentAttribute.self)
            return try parse(text, attributes: attributes)
        // {@i text}
        case "i", "italic":
            attributes.formUnion(.emphasized, for: FoundationAttributes.InlinePresentationIntentAttribute.self)
            return try parse(text, attributes: attributes)
        // {@s text}
        case "s", "strike":
            attributes.formUnion(.strikethrough, for: FoundationAttributes.InlinePresentationIntentAttribute.self)
            return try parse(text, attributes: attributes)
        // {@s2 text}
        case "s2", "strikeDouble":
            attributes.formUnion(.strikethrough, for: FoundationAttributes.InlinePresentationIntentAttribute.self)
            attributes.formUnion(.doubleStrikethrough, for: Attributes.TextStyleAttribute.self)
            return try parse(text, attributes: attributes)
        // {@u text}
        case "u", "underline":
            attributes.formUnion(.underline, for: Attributes.TextStyleAttribute.self)
            return try parse(text, attributes: attributes)
        // {@u2 text}
        case "u2", "underlineDouble":
            attributes.formUnion(.doubleUnderline, for: Attributes.TextStyleAttribute.self)
            return try parse(text, attributes: attributes)
        // {@sup text}
        case "sup":
            attributes.formUnion(.superscript, for: Attributes.TextStyleAttribute.self)
            return try parse(text, attributes: attributes)
        // {@sub text}
        case "sub":
            attributes.formUnion(.subscript, for: Attributes.TextStyleAttribute.self)
            return try parse(text, attributes: attributes)
        // {@kbd text}
        case "kbd":
            attributes.formUnion(.keyboard, for: Attributes.TextStyleAttribute.self)
            return try parse(text, attributes: attributes)
        // {@code text}
        case "code":
            attributes.formUnion(.code, for: FoundationAttributes.InlinePresentationIntentAttribute.self)
            return try parse(text, attributes: attributes)
        // {@note text}
        case "note":
            attributes.formUnion(.emphasized, for: FoundationAttributes.InlinePresentationIntentAttribute.self)
            attributes.formUnion(.note, for: Attributes.TextStyleAttribute.self)
            return try parse(text, attributes: attributes)
        // {@comic text}
        case "comic":
            attributes.formUnion(.comic, for: Attributes.TextStyleAttribute.self)
            return try parse(text, attributes: attributes)
        // {@comicH1 text}
        case "comicH1":
            attributes.formUnion([.comic, .comicHeading1], for: Attributes.TextStyleAttribute.self)
            return try parse(text, attributes: attributes)
        // {@comicH2 text}
        case "comicH2":
            attributes.formUnion([.comic, .comicHeading2], for: Attributes.TextStyleAttribute.self)
            return try parse(text, attributes: attributes)
        // {@comicH3 text}
        case "comicH3":
            attributes.formUnion([.comic, .comicHeading3], for: Attributes.TextStyleAttribute.self)
            return try parse(text, attributes: attributes)
        // {@comicH4 text}
        case "comicH4":
            attributes.formUnion([.comic, .comicHeading4], for: Attributes.TextStyleAttribute.self)
            return try parse(text, attributes: attributes)
        // {@comicNote text}
        case "comicNote":
            attributes.formUnion([.comic, .comicNote], for: Attributes.TextStyleAttribute.self)
            return try parse(text, attributes: attributes)
        // {@style text|small-caps;dnd-font}
        case "style":
            for id in arguments[raw: 1, default: ""].split(separator: ";") {
                let style: MarkupTextStyle? = switch id.trimmingCharacters(in: .whitespaces) {
                case "capitalize": .capitalize
                case "dnd-font": .dndFont
                case "large": .large
                case "muted": .muted
                case "small": .small
                case "small-caps": .smallCaps
                default: nil
                }
                if let style {
                    attributes.formUnion(style, for: Attributes.TextStyleAttribute.self)
                }
            }
            return try parse(arguments[raw: 0, default: ""], attributes: attributes)
        // {@font text|font name}
        case "font":
            attributes[Attributes.FontAttribute.self] = arguments[1]
            return try parse(arguments[raw: 0, default: ""], attributes: attributes)
        // {@color text|e40707}
        case "color":
            attributes[Attributes.ColorAttribute.self] = arguments[1]?.colorValue
            return try parse(arguments[raw: 0, default: ""], attributes: attributes)
        // {@highlight text|e40707}
        case "highlight":
            attributes.formUnion(.highlight, for: Attributes.TextStyleAttribute.self)
            attributes[Attributes.HighlightColorAttribute.self] = arguments[1]?.colorValue
            return try parse(arguments[raw: 0, default: ""], attributes: attributes)
        // {@tip text|tooltip}
        case "help", "tip":
            attributes[Attributes.TooltipAttribute.self] = arguments[raw: 1]
            return try parse(arguments[raw: 0, default: ""], attributes: attributes)
        // {@footnote text|footnote text|footnote title}
        case "footnote":
            attributes[Attributes.FootnoteAttribute.self] = MarkupFootnote(text: arguments[raw: 1, default: ""],
                                                                           title: arguments[raw: 2])
            return try parse(arguments[raw: 0, default: ""], attributes: attributes)
        // {@homebrew new text|old text}
        case "homebrew":
            attributes[Attributes.HomebrewAttribute.self] = MarkupHomebrew(replacing: arguments[raw: 1])
            return try parse(arguments[raw: 0, default: "[...]"], attributes: attributes)
        // {@unit amount|singular|plural}
        case "unit":
            let unit = MarkupUnit(amount: arguments[raw: 0, default: ""],
                                  singular: arguments[raw: 1, default: ""],
                                  plural: arguments[raw: 2])
            attributes[Attributes.UnitAttribute.self] = unit
            let isPlural = if let amount = unitAmount(unit) { amount > 1 } else { false }
            return try parse(isPlural ? unit.plural ?? unit.singular + "s" : unit.singular, attributes: attributes)
        // {@atk mw,rw}
        case "atk":
            return label(.attack(text), text: attackText(text, isRoll: false), attributes: attributes)
        // {@atkr m,r}
        case "atkr":
            return label(.attackRoll(text), text: attackText(text, isRoll: true), attributes: attributes)
        // {@actSave dex}
        case "actSave":
            return label(.savingThrow(text), text: savingThrowText(text), attributes: attributes)
        // {@actSaveSuccess}
        case "actSaveSuccess":
            return label(
                .success,
                text: String(localized: "Success:", bundle: .module, locale: locale),
                attributes: attributes,
            )
        // {@actSaveFail}, {@actSaveFail 2}
        case "actSaveFail":
            guard let ordinal = arguments[0] else {
                return label(.failure(ordinal: nil),
                             text: String(localized: "Failure:", bundle: .module, locale: locale),
                             attributes: attributes)
            }
            return label(.failure(ordinal: ordinal), text: failureText(ordinal), attributes: attributes)
        // {@actSaveFailBy 5}
        case "actSaveFailBy":
            let amount = arguments[0, default: ""]
            return label(.failureBy(amount),
                         text: String(localized: "Failure by \(amount) or More:", bundle: .module, locale: locale),
                         attributes: attributes)
        // {@actSaveSuccessOrFail}
        case "actSaveSuccessOrFail":
            return label(.failureOrSuccess,
                         text: String(localized: "Failure or Success:", bundle: .module, locale: locale),
                         attributes: attributes)
        // {@actTrigger}
        case "actTrigger":
            return label(
                .trigger,
                text: String(localized: "Trigger:", bundle: .module, locale: locale),
                attributes: attributes,
            )
        // {@actResponse}, {@actResponse d}
        case "actResponse":
            return label(.response,
                         text: text.contains("d")
                             ? String(localized: "Response\u{2014}", bundle: .module, locale: locale)
                             : String(localized: "Response:", bundle: .module, locale: locale),
                         attributes: attributes)
        // {@h}
        case "h":
            return label(
                .hit,
                text: String(localized: "Hit:", bundle: .module, locale: locale),
                suffix: " ",
                attributes: attributes,
            )
        // {@m}
        case "m":
            return label(
                .miss,
                text: String(localized: "Miss:", bundle: .module, locale: locale),
                suffix: " ",
                attributes: attributes,
            )
        // {@hom}
        case "hom":
            return label(.hitOrMiss,
                         text: String(localized: "Hit or Miss:", bundle: .module, locale: locale),
                         suffix: " ",
                         attributes: attributes)
        // {@dc 13|display text}
        case "dc":
            let value = arguments[0, default: ""]
            attributes[Attributes.DifficultyClassAttribute.self] = try difficultyClass(value)
            return try AttributedString(
                String(localized: "DC ", bundle: .module, locale: locale),
                attributes: attributes,
            )
                + parse(arguments[raw: 1, default: value], attributes: attributes)
        // {@dcYourSpellSave display text}
        case "dcYourSpellSave":
            attributes[Attributes.DifficultyClassAttribute.self] = .spellSave
            return try parse(
                arguments[raw: 0] ?? String(localized: "your spell save DC", bundle: .module, locale: locale),
                attributes: attributes,
            )
        // {@dice 1d6+2|display text|roll name}
        case "dice":
            let expression = arguments[raw: 0, default: ""]
            attributes[Attributes.RollAttribute.self] = try .dice(dice(expression), name: arguments[raw: 2])
            return try parse(diceText(expression, displayText: arguments[raw: 1]), attributes: attributes)
        // {@autodice 1d6+2|display text|roll name}
        case "autodice":
            let expression = arguments[raw: 0, default: ""]
            attributes[Attributes.RollAttribute.self] = try .autoDice(dice(expression), name: arguments[raw: 2])
            return try parse(diceText(expression, displayText: arguments[raw: 1]), attributes: attributes)
        // {@damage 2d6+3|display text|roll name|damage type}
        case "damage":
            let expression = arguments[raw: 0, default: ""]
            attributes[Attributes.RollAttribute.self] = try .damage(dice(expression),
                                                                    name: arguments[raw: 2],
                                                                    type: arguments[raw: 3])
            return try parse(diceText(expression, displayText: arguments[raw: 1]), attributes: attributes)
        // {@d20 +3|display text|roll name}
        case "d20":
            let modifier = arguments[raw: 0, default: ""]
            attributes[Attributes.RollAttribute.self] = try .d20(self.modifier(modifier), name: arguments[raw: 2])
            return try parse(substitutingVariables(in: arguments[raw: 1]) ?? modifierText(modifier),
                             attributes: attributes)
        // {@hit +5|display text|roll name}
        case "hit":
            let modifier = arguments[raw: 0, default: ""]
            attributes[Attributes.RollAttribute.self] = try .hit(self.modifier(modifier), name: arguments[raw: 2])
            return try parse(substitutingVariables(in: arguments[raw: 1]) ?? modifierText(modifier),
                             attributes: attributes)
        // {@initiative +2|display text}
        case "initiative":
            let modifier = arguments[raw: 0, default: ""]
            attributes[Attributes.RollAttribute.self] = try .initiative(self.modifier(modifier))
            return try parse(substitutingVariables(in: arguments[raw: 1]) ?? modifierText(modifier),
                             attributes: attributes)
        // {@chance 25|display text|roll name|success text|failure text}
        case "chance":
            let percent = arguments[raw: 0, default: ""]
            attributes[Attributes.RollAttribute.self] = try .chance(number(percent),
                                                                    name: arguments[raw: 2],
                                                                    success: arguments[raw: 3],
                                                                    failure: arguments[raw: 4])
            return try parse(
                arguments[raw: 1] ?? String(localized: "\(percent) percent", bundle: .module, locale: locale),
                attributes: attributes,
            )
        // {@coinflip display text|roll name|success text|failure text}
        case "coinflip":
            attributes[Attributes.RollAttribute.self] = .coinFlip(name: arguments[raw: 1],
                                                                  success: arguments[raw: 2],
                                                                  failure: arguments[raw: 3])
            return try parse(arguments[raw: 0] ?? String(localized: "flip a coin", bundle: .module, locale: locale),
                             attributes: attributes)
        // {@recharge 5|m}
        case "recharge":
            let value: Int? = if let text = arguments[0] { Int(text) } else { 6 }
            let range = value.map { $0 < 6 ? "\($0)\u{2013}6" : "\($0)" } ?? "?"
            let isMinimal = arguments[1]?.contains("m") ?? false
            attributes[Attributes.RollAttribute.self] = .recharge(value)
            return try parse(isMinimal
                ? String(localized: "Recharge \(range)", bundle: .module, locale: locale)
                : String(localized: "(Recharge \(range))", bundle: .module, locale: locale),
                attributes: attributes)
        // {@ability str 20|display text|roll name}
        case "ability":
            let (abbreviation, score) = arguments[raw: 0, default: ""].splitFirstWord()
            let ability = try ability(abbreviation)
            let value = try number(score)
            let modifier = Int((Double(value - 10) / 2).rounded(.down))
            attributes[Attributes.RollAttribute.self] = .abilityCheck(ability: ability,
                                                                      score: .score(value),
                                                                      name: arguments[raw: 2])
            return try parse(arguments[raw: 1]
                ?? String(
                    localized: "\(value)\u{A0}(\(modifierText(String(modifier))))",
                    bundle: .module,
                    locale: locale,
                ),
                attributes: attributes)
        // {@savingThrow str +5|display text|roll name}
        case "savingThrow":
            let (abbreviation, modifier) = arguments[raw: 0, default: ""].splitFirstWord()
            attributes[Attributes.RollAttribute.self] = try .savingThrow(ability: ability(abbreviation),
                                                                         modifier: self.modifier(modifier),
                                                                         name: arguments[raw: 2])
            return try parse(arguments[raw: 1] ?? (Int(modifier) != nil ? modifierText(modifier) : modifier),
                             attributes: attributes)
        // {@skillCheck animal_handling +5|display text|roll name}
        case "skillCheck":
            let (name, modifier) = arguments[raw: 0, default: ""].splitFirstWord()
            attributes[Attributes.RollAttribute.self] = try .skillCheck(skill: skill(name),
                                                                        modifier: self.modifier(modifier),
                                                                        name: arguments[raw: 2])
            return try parse(arguments[raw: 1] ?? (Int(modifier) != nil ? modifierText(modifier) : modifier),
                             attributes: attributes)
        // {@scaledice 2d6|1,3,5,7,9|1d6|mode|display text}
        case "scaledice":
            attributes[Attributes.RollAttribute.self] = try .leveledDice(leveledDice(arguments))
            return try parse(arguments[raw: 4] ?? arguments[raw: 2, default: ""], attributes: attributes)
        // {@scaledamage 2d6|1,3,5,7,9|1d6|mode|display text}
        case "scaledamage":
            attributes[Attributes.RollAttribute.self] = try .leveledDamage(leveledDice(arguments))
            return try parse(arguments[raw: 4] ?? arguments[raw: 2, default: ""], attributes: attributes)
        // {@hitYourSpellAttack display text}
        case "hitYourSpellAttack":
            attributes[Attributes.RollAttribute.self] = .spellAttack
            return try parse(
                arguments[raw: 0] ?? String(localized: "your spell attack modifier", bundle: .module, locale: locale),
                attributes: attributes,
            )
        // {@link text|https://example.com}, {@link https://example.com}
        case "link":
            attributes.link = URL(link: arguments[1] ?? arguments[0, default: ""])
            return try parse(arguments[raw: 0, default: ""], attributes: attributes)
        // {@filter text|page|filter=value|filter=value}
        case "filter":
            attributes[Attributes.ReferenceAttribute.self] = .filter(page: arguments[1],
                                                                     filters: Array(arguments.values.dropFirst(2)))
            return try parse(arguments[raw: 0, default: ""], attributes: attributes)
        // {@5etools text|page.html|hash}
        case "5etools":
            attributes[Attributes.ReferenceAttribute.self] = .page(path: arguments[1], hash: arguments[2])
            return try parse(arguments[raw: 0, default: ""], attributes: attributes)
        // {@5etoolsImg text|path/to/image.webp}
        case "5etoolsImg":
            attributes[Attributes.ReferenceAttribute.self] = .image(path: arguments[1])
            return try parse(arguments[raw: 0, default: ""], attributes: attributes)
        // {@5etoolsAudio text|path/to/audio.opus}
        case "5etoolsAudio":
            attributes[Attributes.ReferenceAttribute.self] = .audio(path: arguments[1])
            return try parse(arguments[raw: 0, default: ""], attributes: attributes)
        // {@loader text|path/to/homebrew.json|mode}
        case "loader":
            attributes[Attributes.ReferenceAttribute.self] = .loader(path: arguments[1], mode: arguments[2])
            return try parse(arguments[raw: 0, default: ""], attributes: attributes)
        // {@book text|id|chapter|section|index}
        case "book":
            attributes[Attributes.ReferenceAttribute.self] = .book(id: arguments[1],
                                                                   chapter: arguments[int: 2],
                                                                   section: arguments[3],
                                                                   index: arguments[int: 4])
            return try parse(arguments[0, default: ""], attributes: attributes)
        // {@adventure text|id|chapter|section|index}
        case "adventure":
            attributes[Attributes.ReferenceAttribute.self] = .adventure(id: arguments[1],
                                                                        chapter: arguments[int: 2],
                                                                        section: arguments[3],
                                                                        index: arguments[int: 4])
            return try parse(arguments[0, default: ""], attributes: attributes)
        // {@area name|id|flags}
        case "area":
            let flags = arguments[2, default: ""]
            let name = arguments[raw: 0, default: ""]
            let areaText = if flags.contains("x") {
                name
            } else if flags.contains("u") {
                String(localized: "Area \(name)", bundle: .module, locale: locale)
            } else {
                String(localized: "area \(name)", bundle: .module, locale: locale)
            }
            attributes[Attributes.ReferenceAttribute.self] = .area(id: arguments[1])
            return try parse(areaText, attributes: attributes)
        // {@card name|set|source|display text}
        case "card":
            attributes[Attributes.ReferenceAttribute.self] = .card(name: arguments[0, default: ""],
                                                                   set: arguments[1],
                                                                   source: arguments[2])
            return try parse(arguments[3] ?? arguments[0, default: ""], attributes: attributes)
        // {@deity name|pantheon|source|display text}
        case "deity":
            attributes[Attributes.ReferenceAttribute.self] = .deity(name: arguments[0, default: ""],
                                                                    pantheon: arguments[1],
                                                                    source: arguments[2])
            return try parse(arguments[3] ?? arguments[0, default: ""], attributes: attributes)
        // {@class name|source|display text|subclass name|subclass source|feature}
        case "class":
            attributes[Attributes.ReferenceAttribute.self] = .characterClass(name: arguments[0, default: ""],
                                                                             source: arguments[1],
                                                                             subclassName: arguments[3],
                                                                             subclassSource: arguments[4],
                                                                             feature: arguments[5])
            return try parse(arguments[2] ?? arguments[0, default: ""], attributes: attributes)
        // {@subclass name|class name|class source|source|display text}
        case "subclass":
            attributes[Attributes.ReferenceAttribute.self] = .subclass(name: arguments[0, default: ""],
                                                                       className: arguments[1],
                                                                       classSource: arguments[2],
                                                                       source: arguments[3])
            return try parse(arguments[4] ?? arguments[0, default: ""], attributes: attributes)
        // {@subclassFluff name|class name|class source|source|display text}
        case "subclassFluff":
            attributes[Attributes.ReferenceAttribute.self] = .subclassFluff(name: arguments[0, default: ""],
                                                                            className: arguments[1],
                                                                            classSource: arguments[2],
                                                                            source: arguments[3])
            return try parse(arguments[4] ?? arguments[0, default: ""], attributes: attributes)
        // {@classFeature name|class name|class source|level|source|display text}
        case "classFeature":
            attributes[Attributes.ReferenceAttribute.self] = .classFeature(name: arguments[0, default: ""],
                                                                           className: arguments[1],
                                                                           classSource: arguments[2],
                                                                           level: arguments[int: 3],
                                                                           source: arguments[4])
            return try parse(arguments[5] ?? arguments[0, default: ""], attributes: attributes)
        // {@subclassFeature name|class name|class source|subclass name|subclass source|level|source|display text}
        case "subclassFeature":
            attributes[Attributes.ReferenceAttribute.self] = .subclassFeature(name: arguments[0, default: ""],
                                                                              className: arguments[1],
                                                                              classSource: arguments[2],
                                                                              subclassName: arguments[3],
                                                                              subclassSource: arguments[4],
                                                                              level: arguments[int: 5],
                                                                              source: arguments[6])
            return try parse(arguments[7] ?? arguments[0, default: ""], attributes: attributes)
        // {@quickref name|source|chapter|header|display text}
        case "quickref":
            attributes[Attributes.ReferenceAttribute.self] = .quickReference(name: arguments[0, default: ""],
                                                                             source: arguments[1],
                                                                             chapter: arguments[int: 2],
                                                                             header: arguments[3])
            return try parse(arguments[4] ?? arguments[0, default: ""], attributes: attributes)
        // {@spell name|source|display text}, and the other tags for content identified by name and source.
        default:
            guard let entity = Entity(markupTag: tag) else {
                throw MarkupError.unknownTag(tag)
            }
            attributes[Attributes.ReferenceAttribute.self] = .content(entity,
                                                                      name: arguments[0, default: ""],
                                                                      source: arguments[1])
            return try parse(arguments[2] ?? arguments[0, default: ""], attributes: attributes)
        }
    }

    /// Returns the ability for an abbreviation.
    /// - Parameter abbreviation: Abbreviation as written in the markup, such as `str` or `dex`.
    /// - Returns: The ability.
    /// - Throws: ``MarkupError/unknownAbility(_:)`` if the abbreviation is not that of an ability.
    private func ability(_ abbreviation: String) throws(MarkupError) -> Ability {
        guard let ability = Ability(abbreviation: abbreviation.lowercased()) else {
            throw MarkupError.unknownAbility(abbreviation)
        }

        return ability
    }

    /// Returns the display text for an attack.
    /// - Parameters:
    ///   - codes: Attack type codes, as held by ``MarkupLabel/attack(_:)`` and ``MarkupLabel/attackRoll(_:)``.
    ///   - isRoll: Whether the label is for an attack roll, rather than an attack.
    /// - Returns: Localized text such as "Melee or Ranged Weapon Attack:".
    private func attackText(_ codes: String, isRoll: Bool) -> String {
        // Codes are groups of letters separated by commas, such as "mw,rw".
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
                String(localized: "Melee", bundle: .module, locale: locale)
            } else if group.contains("r") {
                String(localized: "Ranged", bundle: .module, locale: locale)
            } else if group.contains("g") {
                String(localized: "Magical", bundle: .module, locale: locale)
            } else if group.contains("a") {
                String(localized: "Area", bundle: .module, locale: locale)
            } else {
                nil
            }
            let method: String? = if group.contains("w") {
                String(localized: "Weapon", bundle: .module, locale: locale)
            } else if group.contains("s") {
                String(localized: "Spell", bundle: .module, locale: locale)
            } else if group.contains("p") {
                String(localized: "Power", bundle: .module, locale: locale)
            } else {
                nil
            }

            return switch (type, method) {
            case let (type?, method?): String(localized: "\(type) \(method)", bundle: .module, locale: locale)
            case let (type?, nil): type
            case let (nil, method?): method
            case (nil, nil): nil
            }
        }

        guard !kinds.isEmpty else {
            return isRoll
                ? String(localized: "Attack Roll:", bundle: .module, locale: locale)
                : String(localized: "Attack:", bundle: .module, locale: locale)
        }

        let kind = kinds.formatted(.list(type: .or).locale(locale))
        return isRoll
            ? String(localized: "\(kind) Attack Roll:", bundle: .module, locale: locale)
            : String(localized: "\(kind) Attack:", bundle: .module, locale: locale)
    }

    /// Returns the difficulty class for a value.
    /// - Parameter text: Value as written in the markup.
    /// - Returns: The difficulty class, or the template when the value has parts to be filled in.
    /// - Throws: ``MarkupError/invalidNumber(_:)`` if the value is not a template or whole number.
    private func difficultyClass(_ text: String) throws(MarkupError) -> MarkupDifficultyClass {
        if text.contains("<$") {
            return .template(text)
        }

        return try .value(number(text))
    }

    /// Returns the dice for a dice expression.
    /// - Parameter expression: Dice expression as written in the markup.
    /// - Returns: The dice notation, the alternatives when there are several, or the template when the expression has
    ///   parts to be filled in.
    /// - Throws: ``MarkupError/invalidDice(_:)`` if the expression is not a template or dice notation.
    private func dice(_ expression: String) throws(MarkupError) -> MarkupDice {
        if expression.contains("<$") {
            return .template(expression)
        }

        // 1d6, or 1d6;1d8 for alternatives.
        let alternatives = expression.split(separator: ";", omittingEmptySubsequences: false)
        let notations = alternatives.compactMap { Dice(string: String($0)) }
        guard notations.count == alternatives.count else {
            throw MarkupError.invalidDice(expression)
        }

        return if notations.count == 1 {
            .dice(notations[0])
        } else {
            .alternatives(notations)
        }
    }

    /// Returns the display text for a dice expression.
    /// - Parameters:
    ///   - expression: Dice expression as written in the markup.
    ///   - displayText: Display text given in the markup to use instead of the expression, if any.
    /// - Returns: Text to display, with variables and prompts replaced by their descriptions.
    private func diceText(_ expression: String, displayText: String?) -> String {
        if let displayText = substitutingVariables(in: displayText) {
            return replacingPrompts(in: displayText)
        }
        return replacingPrompts(in: (substitutingVariables(in: expression) ?? "").replacing(";", with: "/"))
    }

    /// Returns the display text for the nth failure of a saving throw.
    /// - Parameter ordinal: Which failure this is, as written in the markup.
    /// - Returns: Localized text such as "Second Failure:".
    private func failureText(_ ordinal: String) -> String {
        guard let value = Int(ordinal) else {
            return String(localized: "\(ordinal) Failure:", bundle: .module, locale: locale)
        }

        // NumberFormatter can spell out cardinals, but not ordinals, so the usual ones are whole strings.
        switch value {
        case 1: return String(localized: "First Failure:", bundle: .module, locale: locale)
        case 2: return String(localized: "Second Failure:", bundle: .module, locale: locale)
        case 3: return String(localized: "Third Failure:", bundle: .module, locale: locale)
        default:
            let formatter = NumberFormatter()
            formatter.numberStyle = .ordinal
            formatter.locale = locale
            let number = formatter.string(from: value as NSNumber) ?? ordinal
            return String(localized: "\(number) Failure:", bundle: .module, locale: locale)
        }
    }

    /// Returns the text of a tag that only generates a fixed label.
    /// - Parameters:
    ///   - label: Label the tag stands for.
    ///   - text: Localized text of the label.
    ///   - suffix: Text following the label, which is not part of it.
    ///   - attributes: Attributes inherited from the surrounding text.
    /// - Returns: `text` emphasized and marked with `label`, followed by `suffix`.
    private func label(_ label: MarkupLabel,
                       text: String,
                       suffix: String = "",
                       attributes: AttributeContainer)
        -> AttributedString
    {
        var labelAttributes = attributes
        labelAttributes[Attributes.LabelAttribute.self] = label
        labelAttributes.formUnion(.emphasized, for: FoundationAttributes.InlinePresentationIntentAttribute.self)
        return AttributedString(text, attributes: labelAttributes) + AttributedString(suffix, attributes: attributes)
    }

    /// Returns the dice that increase with level for the arguments of a tag.
    /// - Parameter arguments: Arguments of the tag, which are the dice at the lowest level, the levels, the dice
    ///   added for each step above the lowest, and the mode.
    /// - Returns: The dice that increase with level.
    /// - Throws: ``MarkupError`` if any of the arguments is not valid.
    private func leveledDice(_ arguments: Arguments) throws(MarkupError) -> MarkupLeveledDice {
        let increment = arguments[raw: 2, default: ""]
        guard let incrementDice = Dice(string: increment) else {
            throw MarkupError.invalidDice(increment)
        }

        let mode: MarkupLeveledDice.Mode = switch arguments[raw: 3] {
        case nil: .spellSlot
        case "psi": .psiPoints
        case let mode?: throw MarkupError.unknownMode(mode)
        }

        return try MarkupLeveledDice(base: dice(arguments[raw: 0, default: ""]),
                                     increment: incrementDice,
                                     levels: levels(arguments[raw: 1, default: ""]),
                                     mode: mode)
    }

    /// Returns the levels for a list of them.
    /// - Parameter text: Levels as written in the markup, each a whole number or a range of them.
    /// - Returns: The levels.
    /// - Throws: ``MarkupError/invalidLevels(_:)`` if the list is empty, or has a part that is not a whole number
    ///   or range.
    private func levels(_ text: String) throws(MarkupError) -> Set<Int> {
        // 1,3,5 or 3-9.
        let ranges = text.split(separator: ",", omittingEmptySubsequences: false).map { part -> ClosedRange<Int>? in
            // A whole number alone is a range of only itself.
            let bounds = part.split(separator: "-", omittingEmptySubsequences: false).map {
                Int($0.trimmingCharacters(in: .whitespaces))
            }
            guard bounds.count <= 2,
                  let lower = bounds.first ?? nil,
                  let upper = bounds.last ?? nil,
                  lower <= upper
            else { return nil }

            return lower...upper
        }
        guard ranges.allSatisfy({ $0 != nil }) else {
            throw MarkupError.invalidLevels(text)
        }

        return ranges.compactMap(\.self).reduce(into: Set<Int>()) { $0.formUnion($1) }
    }

    /// Returns the modifier for a value.
    /// - Parameter text: Modifier as written in the markup.
    /// - Returns: The modifier, or special rules holding the template when the value has parts to be filled in.
    /// - Throws: ``MarkupError/invalidNumber(_:)`` if the value is not a template or whole number.
    private func modifier(_ text: String) throws(MarkupError) -> AbilityModifier {
        if text.contains("<$") {
            return .special(text)
        }

        return try .modifier(number(text))
    }

    /// Returns the display text for a modifier.
    /// - Parameter modifier: Modifier as written in the markup, which may not be a number.
    /// - Returns: A number formatted with its sign, and anything else prefixed with `+` unless it has a sign.
    private func modifierText(_ modifier: String) -> String {
        let trimmed = modifier.trimmingCharacters(in: .whitespaces)
        if let value = Int(trimmed) {
            return value.formatted(.number.sign(strategy: .always()).locale(locale))
        }
        return trimmed.hasPrefix("+") || trimmed.hasPrefix("-") ? modifier : "+\(modifier)"
    }

    /// Returns the whole number for a value.
    /// - Parameter text: Number as written in the markup, which may have a sign and whitespace around it.
    /// - Returns: The number.
    /// - Throws: ``MarkupError/invalidNumber(_:)`` if the value is not a whole number.
    private func number(_ text: String) throws(MarkupError) -> Int {
        guard let value = Int(text.trimmingCharacters(in: .whitespaces)) else {
            throw MarkupError.invalidNumber(text)
        }

        return value
    }

    /// Returns a note of the amount in the original recipe.
    /// - Parameter name: Name of the variable that the amount fills in.
    /// - Returns: Localized text, or `nil` if the ingredient hasn't been scaled or the amount is written the same.
    private func originalAmountNote(_ name: String) -> String? {
        guard let variable = Entry.Ingredient.Variable(name),
              let amount = ingredient?.originalAmounts[variable.index]
        else { return nil }

        let text = variable.text(for: amount, locale: locale)
        guard text != variableText(name) else { return nil }
        return String(localized: "In the original recipe: \(text)", bundle: .module, locale: locale)
    }

    /// Returns text with each prompt for a number replaced by a placeholder.
    /// - Parameter text: Text that may contain prompts.
    /// - Returns: `text` with each prompt replaced by `(𝑛)`.
    private func replacingPrompts(in text: String) -> String {
        // #$prompt_number:title=Enter a Number$#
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

    /// Returns the display text for a saving throw.
    /// - Parameter abbreviation: Abbreviation of the ability as written in the markup.
    /// - Returns: Localized text such as "Dexterity Saving Throw:", using `abbreviation` when it is not an ability.
    private func savingThrowText(_ abbreviation: String) -> String {
        let name = Ability(abbreviation: abbreviation.lowercased())?.formatted(.ability().locale(locale))
        return String(localized: "\(name ?? abbreviation) Saving Throw:", bundle: .module, locale: locale)
    }

    /// Returns the skill for a name.
    /// - Parameter name: Name as written in the markup.
    /// - Returns: The skill.
    /// - Throws: ``MarkupError/unknownSkill(_:)`` if the name is not that of a skill.
    private func skill(_ name: String) throws(MarkupError) -> Skill {
        // stealth or animal_handling.
        guard let skill = Skill(rawValue: name.replacing("_", with: " ").lowercased()) else {
            throw MarkupError.unknownSkill(name)
        }

        return skill
    }

    /// Returns display text with the names of summoning variables replaced by their descriptions.
    /// - Parameter displayText: Text that may contain the names of variables.
    /// - Returns: `displayText` with each name replaced by localized text, or `nil` if `displayText` is `nil`.
    private func substitutingVariables(in displayText: String?) -> String? {
        displayText?
            .replacing(
                "summonSpellLevel",
                with: String(localized: "the spell's level", bundle: .module, locale: locale),
            )
            .replacing("summonClassLevel", with: String(localized: "your class level", bundle: .module, locale: locale))
    }

    /// Returns the amount that chooses between the forms of a unit.
    /// - Parameter unit: Unit given in the markup.
    /// - Returns: Amount, taken from the ingredient when it is a variable, or `nil` if it is not a number.
    private func unitAmount(_ unit: MarkupUnit) -> Double? {
        let text = unit.amount.trimmingCharacters(in: .whitespaces)
        guard case let .variable(name)? = split(text).first else { return Double(text) }
        guard let variable = Entry.Ingredient.Variable(name), let amount = ingredient?.amounts[variable.index] else {
            return nil
        }

        return variable.rounded(amount)
    }

    /// Returns the text that fills in a variable.
    /// - Parameter name: Name of the variable.
    /// - Returns: Amount of the ingredient that the variable names, or `nil` if there is none.
    private func variableText(_ name: String) -> String? {
        guard let variable = Entry.Ingredient.Variable(name), let amount = ingredient?.amounts[variable.index] else {
            return nil
        }

        return variable.text(for: amount, locale: locale)
    }
}

extension MarkupParser {
    /// Arguments of a tag.
    struct Arguments {
        /// Arguments as written, including those that are empty.
        var values: [String]

        /// Creates the arguments of a tag by splitting its text.
        ///
        /// - Parameter text: Text of the tag following its name.
        init(_ text: String) {
            // Pipes separate arguments, except for those inside a nested tag or escaped with a backslash.
            // A brace that doesn't begin a tag or variable is text, as it is when finding tags.
            values = []
            var current = ""
            var depth = 0

            var previous: Character?
            for index in text.indices {
                let character = text[index]
                if character == "{", ["@", "="].contains(text[text.index(after: index)...].first) {
                    depth += 1
                    current.append(character)
                } else if character == "}" {
                    if depth > 0 {
                        depth -= 1
                    }
                    current.append(character)
                } else if character == "|", depth == 0, previous != "\\" {
                    values.append(current)
                    current = ""
                } else {
                    current.append(character)
                }
                previous = character
            }

            values.append(current)
        }

        /// Returns the argument with whitespace trimmed, or `nil` if missing or empty.
        subscript(index: Int) -> String? {
            guard index < values.count else { return nil }
            let value = values[index].trimmingCharacters(in: .whitespaces)
            return value.isEmpty ? nil : value
        }

        /// Returns the argument with whitespace trimmed, or `default` if missing or empty.
        subscript(index: Int, default default: String) -> String {
            self[index] ?? `default`
        }

        /// Returns the argument as an integer, or `nil` if missing or not an integer.
        subscript(int index: Int) -> Int? {
            self[index].flatMap { Int($0) }
        }

        /// Returns the argument as written, or `nil` if missing or empty.
        subscript(raw index: Int) -> String? {
            guard index < values.count, !values[index].isEmpty else { return nil }
            return values[index]
        }

        /// Returns the argument as written, or `default` if missing or empty.
        subscript(raw index: Int, default default: String) -> String {
            self[raw: index] ?? `default`
        }
    }
}

extension MarkupParser {
    /// Part of a string split by its top-level tags.
    enum Part: Equatable {
        /// Tag, with its name and the text that follows the name, which holds its arguments.
        case tag(name: String, text: String)

        /// Text outside of any tag.
        case text(String)

        /// Variable, with its name.
        case variable(String)
    }
}

private extension AttributeContainer {
    /// Adds members to the value of an attribute that is a set.
    /// - Parameters:
    ///   - value: Members to add to the current value of the attribute, or to an empty set if it has none.
    ///   - key: Type of the attribute.
    mutating func formUnion<K: AttributedStringKey>(_ value: K.Value, for key: K.Type)
        where K.Value: SetAlgebra & Sendable
    {
        self[key] = (self[key] ?? K.Value()).union(value)
    }
}

extension Entity {
    /// Creates the entity that a tag for content identified by name and source refers to.
    /// - Parameter tag: Name of the tag.
    /// - Returns: `nil` if `tag` is not such a tag.
    init?(markupTag tag: String) {
        switch tag {
        case "action", "background", "backgroundFluff", "boon", "charoption", "classFluff", "condition", "cult",
             "deck", "disease", "facility", "feat", "hazard", "item", "itemFluff", "itemMastery", "itemProperty",
             "language", "object", "psionic", "race", "raceFluff", "recipe", "recipeFluff", "reward", "sense",
             "skill", "spell", "spellFluff", "status", "table", "trap", "variantrule", "vehicle":
            self = Entity(rawValue: tag)
        case "cite": self = .citation
        case "creature": self = .creature
        case "creatureFluff": self = .creatureFluff
        case "crochet": self = .crochetPattern
        case "crochetFluff": self = .crochetPatternFluff
        case "legroup": self = .legendaryGroup
        case "optfeature": self = .optionalFeature
        case "vehupgrade": self = .vehicleUpgrade
        default: return nil
        }
    }

    /// Name of the tag for content of the entity identified by name and source, or `nil` when there is no such tag.
    var markupTag: String? {
        switch self {
        case .citation: "cite"
        case .creature: "creature"
        case .creatureFluff: "creatureFluff"
        case .crochetPattern: "crochet"
        case .crochetPatternFluff: "crochetFluff"
        case .legendaryGroup: "legroup"
        case .optionalFeature: "optfeature"
        case .vehicleUpgrade: "vehupgrade"
        default: Entity(markupTag: rawValue) == self ? rawValue : nil
        }
    }
}

private extension String {
    /// Color without the prefix that marks it as hexadecimal.
    var colorValue: String {
        if hasPrefix("#") { String(dropFirst()) } else { self }
    }

    /// Splits the string at its first whitespace.
    /// - Returns: First word of the string, and the remaining words joined by single spaces.
    func splitFirstWord() -> (String, String) {
        let words = split(separator: " ", omittingEmptySubsequences: true)
        return (words.first.map(String.init) ?? "", words.dropFirst().joined(separator: " "))
    }
}

private extension URL {
    /// Creates a URL from the target of a link.
    /// - Parameter link: Target as written in the markup, which is assumed to be `http` if it has no scheme.
    init?(link: String) {
        let hasScheme = if let colon = link.firstIndex(of: ":"), colon != link.startIndex {
            link[..<colon].allSatisfy { $0.isASCII && $0.isLetter }
        } else {
            false
        }
        self.init(string: hasScheme ? link : "http://\(link)")
    }
}

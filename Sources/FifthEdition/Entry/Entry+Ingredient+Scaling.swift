//
//  Entry+Ingredient+Scaling.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation

extension Entry.Ingredient {
    /// Units that follow an amount, by their singular name, with the plural of each.
    private static let units = [
        "bag": "bags",
        "ball": "balls",
        "bar": "bars",
        "block": "blocks",
        "bottle": "bottles",
        "bulb": "bulbs",
        "bunch": "bunches",
        "bundle": "bundles",
        "can": "cans",
        "clove": "cloves",
        "container": "containers",
        "cube": "cubes",
        "cup": "cups",
        "dash": "dashes",
        "drop": "drops",
        "envelope": "envelopes",
        "fillet": "fillets",
        "fist": "fists",
        "gallon": "gallons",
        "glass": "glasses",
        "handful": "handfuls",
        "head": "heads",
        "inch": "inches",
        "jar": "jars",
        "loaf": "loaves",
        "log": "logs",
        "ounce": "ounces",
        "package": "packages",
        "packet": "packets",
        "piece": "pieces",
        "pinch": "pinches",
        "pint": "pints",
        "pitcher": "pitchers",
        "pod": "pods",
        "pound": "pounds",
        "quart": "quarts",
        "rib": "ribs",
        "scoop": "scoops",
        "sheet": "sheets",
        "slice": "slices",
        "sprig": "sprigs",
        "square": "squares",
        "stalk": "stalks",
        "stick": "sticks",
        "strip": "strips",
        "tablespoon": "tablespoons",
        "teaspoon": "teaspoons",
        "twist": "twists",
        "wedge": "wedges",
        "wheel": "wheels",
    ]

    /// Units that follow an amount, by their plural name, with the singular of each.
    private static let singularUnits = Dictionary(uniqueKeysWithValues: units.map { ($0.value, $0.key) })

    /// Returns the ingredient with its amounts multiplied, and its units made singular or plural to agree.
    ///
    /// An amount that is the size of something stays the same, such as that of "2 (15-ounce) cans".
    ///
    /// The amounts are kept in ``originalAmounts`` as they were before the ingredient was first scaled.
    ///
    /// - Parameter factor: Number to multiply the amounts by.
    func scaled(by factor: Double) -> Self {
        guard case let .string(string) = entry else { return self }

        let parts = MarkupParser(locale: .autoupdatingCurrent).split(string)
        let sizes = sizeAmounts(in: parts)

        var ingredient = self
        for (index, amount) in amounts where !sizes.contains(index) {
            // The data rounds thirds and sixths to two or three places, which would show once they are multiplied.
            let sixths = (amount * 6).rounded() / 6
            let exact = if abs(amount - sixths) < 0.005 { sixths } else { amount }
            ingredient.amounts[index] = (exact * factor * 1_000_000).rounded() / 1_000_000
        }
        if originalAmounts.isEmpty {
            ingredient.originalAmounts = amounts
        }
        ingredient.entry = .string(agreeing(parts, with: ingredient.amounts, sizes: sizes))
        return ingredient
    }

    /// Returns the text of the ingredient with the unit that follows each amount made singular or plural.
    /// - Parameters:
    ///   - parts: Text of the ingredient, split at its variables and tags.
    ///   - newAmounts: Amounts that the units are to agree with.
    ///   - sizes: Numbers of the amounts that are the size of something.
    private func agreeing(_ parts: [MarkupParser.Part], with newAmounts: [Int: Double], sizes: Set<Int>) -> String {
        var isSize = false
        var units: [String: String]?
        return parts.map { part in
            switch part {
            case let .variable(name):
                // {=amount1/v}
                let variable = Variable(name)
                isSize = if let variable { sizes.contains(variable.index) } else { false }
                if isSize {
                    // The unit comes after the size, as in "2 (15-ounce) cans".
                } else if let variable, let old = amounts[variable.index], let new = newAmounts[variable.index],
                          (variable.rounded(old) > 1) != (variable.rounded(new) > 1)
                {
                    units = if variable.rounded(new) > 1 { Self.units } else { Self.singularUnits }
                } else {
                    units = nil
                }
                return "{=\(name)}"
            case let .text(text):
                if !isSize, text.hasPrefix("-") {
                    // There is one piece whatever its length, as in "2-inch piece ginger".
                    units = nil
                }
                guard let words = units else { return text }
                if text != "- to ", text.contains(where: \.isLetter) {
                    units = nil
                }
                return replacingUnit(in: text, from: words)
            case let .tag(name, text):
                // {@unit {=amount1/v}|egg|eggs} already agrees.
                return text.isEmpty ? "{@\(name)}" : "{@\(name) \(text)}"
            }
        }
        .joined()
    }

    /// Returns text with the first unit in it replaced.
    ///
    /// Only the words up to a comma are looked at, since those after it describe the ingredient, as in "2 potatoes, cut
    /// into cubes", and none in parentheses. A word with a hyphen isn't a unit, such as that of "1 14-ounce can".
    ///
    /// - Parameters:
    ///   - text: Text that follows an amount.
    ///   - units: Replacement for each unit.
    private func replacingUnit(in text: String, from units: [String: String]) -> String {
        let phrase = text.prefix { $0 != "," }
        for match in phrase.matches(of: /\([^)]*\)?|[\w-]+/) {
            if let unit = units[match.output.lowercased()] {
                return text.replacingCharacters(in: match.range, with: unit)
            }
        }
        return text
    }

    /// Returns the numbers of the amounts that are the size of something, which is the same however much is made.
    ///
    /// The first amount is never a size, since it is how much of the ingredient there is, as in "2-inch piece ginger",
    /// and nor is the end of a range that it begins.
    ///
    /// - Parameter parts: Text of the ingredient, split at its variables and tags.
    private func sizeAmounts(in parts: [MarkupParser.Part]) -> Set<Int> {
        // Each amount, with the text that follows it.
        let amounts = parts.indices.compactMap { index -> (index: Int, text: String)? in
            guard case let .variable(name) = parts[index], let variable = Variable(name) else { return nil }
            return if index + 1 < parts.endIndex, case let .text(text) = parts[index + 1] {
                (variable.index, text)
            } else {
                (variable.index, "")
            }
        }

        let ranges = [" to ", " or ", "- to "]
        let quantity = amounts.prefix { ranges.contains($0.text) }.count + 1

        // The start of a range is a size when its end is one, so begin with the last.
        var sizes: Set<Int> = []
        var isSize = false
        for (index, text) in amounts.dropFirst(quantity).reversed() {
            // "-ounce) can", " inch thick", " ounces each"
            if !ranges.contains(text) {
                isSize = text.prefixMatch(of: /-|\s(?:inch|inches|minutes)\b|\s\w+ (?:each|per)\b/) != nil
            }
            if isSize {
                sizes.insert(index)
            }
        }
        return sizes
    }
}

//
//  String+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension String: Changeable {
    /// Returns the value with a change made.
    ///
    /// A replacement only changes the string when it reaches ``TextProperty/text``, and only the text between inline
    /// markup tags unless it is tag insensitive, so replacing "goblin" leaves `{@creature goblin|MM}` whole.
    ///
    /// ```swift
    /// try "The {@creature wolf} bites the wolf.".applying(.replace(Replacement("wolf", replacement: "dog")))
    /// // "The {@creature wolf} bites the dog."
    /// ```
    ///
    /// - Parameter change: Change to make.
    /// - Returns: The changed string.
    /// - Throws: ``CopyError/invalidVariable(_:)`` when filling a variable that names an ability that does not exist,
    ///   or whose arithmetic is not valid.
    public func applying(_ change: TextChange) throws(CopyError) -> String {
        switch change {
        case let .addToDC(scalar):
            // {@dc 15} or {@dc 15|display text}, which the change drops, as in 5etools.
            replacing(/\{@dc (?<dc>\d+)(?:\|[^}]+)?\}/) { match in
                if let dc = Int(match.dc) { "{@dc \(String(dc + scalar))}" } else { String(match.0) }
            }
        case let .addToHit(scalar):
            // {@hit 5} or {@hit +5}.
            replacing(/\{@hit (?<bonus>[-+]?\d+)\}/) { match in
                if let bonus = Int(match.bonus) { "{@hit \(String(bonus + scalar))}" } else { String(match.0) }
            }
        case let .replace(replacement, properties) where properties.contains(.text):
            if replacement.isTagInsensitive {
                replacing(replacement)
            } else {
                // Replace in the text before each tag, leaving the tag as written; the empty range at the end brings in
                // the text after the last tag.
                (tagRanges() + [endIndex..<endIndex]).reduce(into: (text: "", index: startIndex)) { result, range in
                    result.text += String(self[result.index..<range.lowerBound]).replacing(replacement) + self[range]
                    result.index = range.upperBound
                }.text
            }
        case .replace:
            self
        case let .replaceVariables(variables):
            try replacingVariables(with: variables)
        }
    }
}

extension String: TextChangeable {}

private extension String {
    /// Returns the string with each `<$variable$>` filled.
    /// - Parameter variables: Values of the variables.
    /// - Returns: The string with each variable whose mode is known replaced by its value.
    /// - Throws: ``CopyError/invalidVariable(_:)`` when a variable names an ability that does not exist, or its
    ///   arithmetic is not valid.
    func replacingVariables(with variables: CopyVariables) throws(CopyError) -> String {
        do {
            // <$name$>, <$dc__cha$>
            return try replacing(/<\$(?<variable>[^$]+)\$>/) { match in
                try variables.value(of: String(match.variable)) ?? String(match.0)
            }
        } catch let error as CopyError {
            throw error
        } catch {
            throw .invalidVariable(self)
        }
    }

    /// Returns the string with each match of a replacement's pattern replaced.
    /// - Parameter replacement: Replacement to make.
    /// - Returns: The changed string.
    func replacing(_ replacement: Replacement) -> String {
        replacing(replacement.pattern.regex) { match in
            var result = ""
            var template = Substring(replacement.replacement)

            // Expand the template as JavaScript does: $$ is a dollar sign, $& the match, $1 to $99 its groups; any
            // other dollar sign, or a group the pattern doesn't have, is kept as written.
            while let dollar = template.firstIndex(of: "$") {
                result += template[..<dollar]
                template = template[template.index(after: dollar)...]

                if template.first == "$" {
                    result += "$"
                    template = template.dropFirst()
                } else if template.first == "&" {
                    result += match.output[0].substring ?? ""
                    template = template.dropFirst()
                } else if case let (group, length)? = template.groupPrefix(count: match.output.count) {
                    result += match.output[group].substring ?? ""
                    template = template.dropFirst(length)
                } else {
                    result += "$"
                }
            }
            return result + template
        }
    }
}

private extension Substring {
    /// Returns the group number at the start of the text following a dollar sign in a replacement template.
    ///
    /// Two digits name a group when the pattern has that many, and otherwise one digit does.
    ///
    /// - Parameter count: Number of outputs of the match, including the whole match.
    /// - Returns: The group and the number of digits naming it, or `nil` when the text names no group.
    func groupPrefix(count: Int) -> (group: Int, length: Int)? {
        // As in JavaScript, which 5etools uses to replace text.
        for length in [2, 1] where prefix(length).count == length && prefix(length).allSatisfy(\.isWholeNumber) {
            if let group = Int(prefix(length)), group > 0, group < count {
                return (group, length)
            }
        }
        return nil
    }
}

//
//  Creature+Languages+Parsing.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 10/9/26.
//

import Foundation
import RegexBuilder

extension Creature.Languages {
    /// Parse languages field from array of strings.
    /// - Parameter strings: Strings of desconstructed field.
    init(strings: [String]) {
        // This goes well beyond 5etools parsing, which treats languages as a list of strings to be joined by commas.
        let languageReference = RegexBuilder.Reference.synchronized(Language?.self)
        let languageRegex = Regex {
            TryCapture(as: languageReference) {
                OneOrMore(.reluctant) {
                    .anyNonNewline.subtracting(.anyOf("("))
                }
                // Matching "(...)" part separately prevents the reluctant capture stopping at "and" inside them.
                Optionally {
                    "("
                    OneOrMore(.anyOf(")").inverted)
                    ")"
                }
            } transform: { match in
                // A language from another source keeps the name its author wrote.
                Language(option: match.lowercased()) ?? Language(rawValue: String(match))
            }
        }

        let languageListReference = RegexBuilder.Reference.synchronized([Language].self)
        let languageListRegex = Regex {
            languageRegex
            ChoiceOf {
                Regex {
                    Optionally {
                        ","
                    }
                    OneOrMore(.whitespace)
                    "and"
                    OneOrMore(.whitespace)
                }
                Regex {
                    ","
                    OneOrMore(.whitespace)
                }
            }
        }
        .ignoresCase()

        let formatter = NumberFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.numberStyle = .spellOut

        let additionalCountReference = RegexBuilder.Reference.synchronized(Int?.self)
        let additionalNoteReference = RegexBuilder.Reference.synchronized(String?.self)
        let additionalRegex = Regex {
            ChoiceOf {
                "any"
                "plus any"
                "plus"
            }
            OneOrMore(.whitespace)
            TryCapture(as: additionalCountReference) {
                OneOrMore(.word)
            } transform: { match in
                formatter.number(from: match.lowercased()) as? Int
            }
            Optionally {
                OneOrMore(.whitespace)
                ChoiceOf {
                    "more"
                    "other"
                }
            }
            Optionally {
                OneOrMore(.whitespace)
                ChoiceOf {
                    "languages"
                    "language"
                }
            }
            Optionally {
                OneOrMore(.whitespace)
                "of your choice"
            }
            Optionally {
                OneOrMore(.whitespace)
                "("
                Capture(as: additionalNoteReference) {
                    OneOrMore(.anyOf(")").inverted)
                } transform: { match in
                    String(match)
                }
                ")"
            }
        }
        .ignoresCase()

        let telepathyReference = RegexBuilder.Reference.synchronized(Telepathy.self)
        let telepathyRegex = Regex {
            Capture(as: telepathyReference) {
                "telepathy"
                OneOrMore(.whitespace)
                OneOrMore(.anyNonNewline)
            } transform: { match in
                Telepathy(string: String(match))
            }
        }
        .ignoresCase()

        let understoodBeginReference = RegexBuilder.Reference.synchronized(Bool?.self)
        let understoodBeginRegex = Regex {
            Capture(as: understoodBeginReference) {
                "understands"
            } transform: { _ in true }
        }
        .ignoresCase()

        let understoodEndReference = RegexBuilder.Reference.synchronized(Bool?.self)
        let understoodEndRegex = Regex {
            Capture(as: understoodEndReference) {
                "but"
                OneOrMore(.whitespace)
                ChoiceOf {
                    "can't"
                    "cannot"
                    "doesn't"
                }
                OneOrMore(.whitespace)
                "speak"
                Optionally {
                    OneOrMore(.whitespace)
                    ChoiceOf {
                        "it"
                        "them"
                    }
                }
            } transform: { _ in true }
        }
        .ignoresCase()

        let regex = Regex {
            Optionally {
                ChoiceOf {
                    understoodBeginRegex
                    "and"
                }
                OneOrMore(.whitespace)
            }
            Capture(as: languageListReference) {
                ZeroOrMore {
                    languageListRegex
                }
            } transform: { match in
                // A capture keeps only the last repetition, so the list is matched again to find each language.
                match.matches(of: languageListRegex)
                    .compactMap { $0[languageReference] }
            }
            ChoiceOf {
                additionalRegex
                Regex {
                    languageRegex
                    Optionally {
                        OneOrMore(.whitespace)
                        additionalRegex
                    }
                }
            }
            Optionally {
                OneOrMore(.whitespace)
                understoodEndRegex
            }
        }

        let stringParts = strings
            .flatMap {
                $0.split(separator: ";")
                    .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            }

        spoken = []
        understood = []
        var inUnderstood = false

        for string in stringParts {
            if let match = string.wholeMatch(of: telepathyRegex) {
                telepathy = match[telepathyReference]
            } else if let match = string.wholeMatch(of: regex) {
                var languages = match[languageListReference]
                if let language = match[languageReference] {
                    languages.append(language)
                }

                let count = (match.output.4 ?? nil) ?? match[additionalCountReference]
                let note = (match.output.5 ?? nil) ?? match[additionalNoteReference]

                if match[understoodBeginReference] == true {
                    inUnderstood = true
                }

                if inUnderstood {
                    understood.formUnion(languages)
                    if let count {
                        additionalUnderstoodCount = count
                    }
                    if let note {
                        additionalUnderstoodNote = note
                    }
                } else {
                    spoken.formUnion(languages)
                    if let count {
                        additionalSpokenCount = count
                    }
                    if let note {
                        additionalSpokenNote = note
                    }
                }

                if match[understoodEndReference] == true {
                    // Some monsters are missing the "understands..." prefix, so move spoken to understood.
                    if !inUnderstood {
                        understood.formUnion(spoken)
                        spoken.removeAll()

                        additionalUnderstoodCount = additionalSpokenCount
                        additionalSpokenCount = nil

                        additionalUnderstoodNote = additionalSpokenNote
                        additionalSpokenNote = nil
                    }
                    inUnderstood = false
                }
            } else {
                let language = Language(rawValue: string)
                if inUnderstood {
                    understood.insert(language)
                } else {
                    spoken.insert(language)
                }
            }
        }
    }

    /// Returns the deconstructed strings of the language set.
    var strings: [String] {
        var strings = spoken
            .sorted { $0.rawValue.lowercased() < $1.rawValue.lowercased() }
            .map { Language(option: $0.rawValue) != nil ? $0.rawValue.capitalized : $0.rawValue }

        let formatter = NumberFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.numberStyle = .spellOut

        if let count = additionalSpokenCount {
            let number = formatter.string(from: count as NSNumber) ?? "\(count)"

            let note = if let additionalSpokenNote {
                " (\(additionalSpokenNote))"
            } else {
                ""
            }

            if !strings.isEmpty {
                strings.append(strings.removeLast()
                    + " plus \(number) other \(count > 1 ? "languages" : "language")\(note)")
            } else {
                strings.append("any \(number) \(count > 1 ? "languages" : "language")\(note)")
            }
        }

        var understoodStrings = understood
            .sorted { $0.rawValue.lowercased() < $1.rawValue.lowercased() }
            .map { Language(option: $0.rawValue) != nil ? $0.rawValue.capitalized : $0.rawValue }

        if let count = additionalUnderstoodCount {
            let number = formatter.string(from: count as NSNumber) ?? "\(count)"

            let note = if let additionalUnderstoodNote {
                " (\(additionalUnderstoodNote))"
            } else {
                ""
            }

            if !understoodStrings.isEmpty {
                understoodStrings.append(understoodStrings.removeLast()
                    + " plus \(number) other \(count > 1 ? "languages" : "language")\(note)")
            } else {
                understoodStrings.append("any \(number) \(count > 1 ? "languages" : "language")\(note)")
            }
        }

        let pronoun = !spoken.isEmpty
            ? (understoodStrings.count > 1 || additionalUnderstoodCount != nil ? " them" : " it")
            : ""

        if understoodStrings.count == 1 {
            understoodStrings = [
                "understands \(understoodStrings[0]) but can't speak\(pronoun)",
            ]
        } else if understoodStrings.count == 2 {
            understoodStrings = [
                "understands \(understoodStrings[0]) and \(understoodStrings[1]) but can't speak\(pronoun)",
            ]
        } else if understoodStrings.count > 2 {
            understoodStrings.insert("understands \(understoodStrings.removeFirst())", at: 0)
            understoodStrings
                .append("and \(understoodStrings.removeLast()) but can't speak\(pronoun)")
        }

        if !strings.isEmpty, !understoodStrings.isEmpty {
            strings.append(strings.removeLast() + "; " + understoodStrings.removeFirst())
        }

        strings.append(contentsOf: understoodStrings)

        if let telepathy {
            if !strings.isEmpty {
                strings.append(strings.removeLast() + "; \(telepathy.string)")
            } else {
                strings.append("\(telepathy.string)")
            }
        }

        return strings
    }
}

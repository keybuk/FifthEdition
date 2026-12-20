//
//  Telepathy+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/19/26.
//

import RegexBuilder

extension Telepathy {
    /// Initialize from the given string.
    /// - Parameter string: The string representation of the telepathic range.
    /// - Returns: The parsed telepathy.
    init(string: String) {
        let rangeRegex = Regex {
            TryCapture {
                OneOrMore(.digit)
            } transform: { match in
                Int(match)
            }
            ChoiceOf {
                Regex {
                    ZeroOrMore(.whitespace)
                    ChoiceOf {
                        "ft."
                        "ft"
                        "feet"
                    }
                }
                Anchor.endOfSubject
            }
        }
        .ignoresCase()

        let noteRegex = Regex {
            Capture {
                OneOrMore(.anyNonNewline)
            }
        }

        let regex = Regex {
            "telepathy"
            OneOrMore(.whitespace)
            Regex {
                rangeRegex
                Optionally {
                    OneOrMore(.whitespace)
                    noteRegex
                }
            }
        }
        .ignoresCase()

        if let match = string.wholeMatch(of: regex) {
            let (_, range, note) = match.output
            self = .telepathy(range: range, note: note.map(String.init))
        } else {
            self = .special(string)
        }
    }

    /// Returns the string representation of the telepathic range.
    var string: String {
        switch self {
        case let .telepathy(range: range, note):
            [
                "telepathy \(range) ft.",
                note,
            ]
            .compactMap(\.self)
            .joined(separator: " ")
        case let .special(special):
            special
        }
    }
}

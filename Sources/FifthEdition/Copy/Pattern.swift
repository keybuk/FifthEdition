//
//  Pattern.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

/// Regular expression that a copy uses to find text.
///
/// The pattern is a `Regex`, with a word boundary that is simply between a word character and anything else.
public struct Pattern: Equatable, Hashable, Sendable {
    /// Source of the regular expression.
    public let source: String

    /// Whether the pattern matches without regard to case.
    public let ignoresCase: Bool

    /// Creates a pattern.
    /// - Parameters:
    ///   - source: Source of the regular expression.
    ///   - ignoresCase: Whether the pattern matches without regard to case.
    /// - Throws: ``CopyError/invalidPattern(_:)`` when `source` is not a valid regular expression.
    public init(_ source: String, ignoresCase: Bool = false) throws(CopyError) {
        do {
            _ = try Regex(source)
        } catch {
            throw .invalidPattern(source)
        }

        self.source = source
        self.ignoresCase = ignoresCase
    }

    /// Creates a pattern with flags.
    /// - Parameters:
    ///   - source: Source of the regular expression.
    ///   - flags: Flags of the regular expression, of which `i` ignores case, and `g` changes nothing, since a copy
    ///     always changes every match.
    /// - Throws: ``CopyError/invalidPattern(_:)`` when `source` is not a valid regular expression, or a flag is not
    ///   known.
    init(_ source: String, flags: String) throws(CopyError) {
        guard flags.allSatisfy({ $0 == "g" || $0 == "i" }) else { throw .invalidPattern(source) }
        try self.init(source, ignoresCase: flags.contains("i"))
    }
}

extension Pattern: ExpressibleByStringLiteral {
    /// Initialize a case-sensitive ``Pattern`` from a string literal.
    /// - Parameter value: Source of the regular expression.
    public init(stringLiteral value: String) {
        do {
            try self.init(value)
        } catch {
            fatalError("Invalid pattern: \(value)")
        }
    }
}

public extension Pattern {
    /// Regular expression of the pattern.
    ///
    /// `Regex` isn't `Sendable`, so the pattern holds its source and builds the expression when it is used.
    var regex: Regex<AnyRegexOutput> {
        // The source was checked when the pattern was created, so it can't fail here.
        let regex = try! Regex(source)

        // 5etools writes patterns in JavaScript syntax, which a Swift Regex parses as written for every pattern it
        // uses: words, \b, groups with alternation, ^, $ and .*. JavaScript's word boundary is the simple one.
        return regex.wordBoundaryKind(.simple).ignoresCase(ignoresCase)
    }
}

//
//  Script.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/15/26.
//

/// Script that languages are written in.
///
/// Scripts are identified by name, and new scripts can be introduced by any source, for example:
/// ```swift
/// let script = Script("Draconic")
/// ```
public struct Script: Equatable, Hashable, RawRepresentable, Sendable {
    /// Name of the script.
    public var rawValue: String

    /// Creates a script with the given name.
    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    /// Creates a script with the given name.
    public init(_ rawValue: String) {
        self.init(rawValue: rawValue)
    }
}

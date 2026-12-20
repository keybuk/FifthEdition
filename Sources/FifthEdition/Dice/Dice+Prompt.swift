//
//  Dice+Prompt.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

public extension Dice {
    /// Number the roller is asked for.
    struct Prompt: Equatable, Hashable, Sendable {
        /// Number used when none is given.
        public var defaultValue: Int?

        /// Largest number that may be given.
        public var maximum: Int?

        /// Smallest number that may be given.
        public var minimum: Int?

        /// Text asking for the number.
        public var title: String

        /// Creates a prompt.
        ///
        /// - Parameters:
        ///   - title: Text asking for the number.
        ///   - defaultValue: Number used when none is given.
        ///   - minimum: Smallest number that may be given.
        ///   - maximum: Largest number that may be given.
        public init(title: String, defaultValue: Int? = nil, minimum: Int? = nil, maximum: Int? = nil) {
            self.defaultValue = defaultValue
            self.maximum = maximum
            self.minimum = minimum
            self.title = title
        }
    }
}

extension Dice.Prompt {
    /// Initialize a prompt from the given string.
    /// - Parameter string: The string representation of the options of the prompt, e.g. `"title=Enter a Number"`.
    /// - Returns: `nil` if the string has no title, or has an option that is not known.
    init?(string: String) {
        let options = string.split(separator: ",").map { $0.split(separator: "=", maxSplits: 1) }
        guard options.allSatisfy({ $0.count == 2 && ["default", "max", "min", "title"].contains(String($0[0])) }),
              let title = options.last(where: { $0[0] == "title" })?[1]
        else { return nil }

        let number = { (name: String) -> Int? in
            if let option = options.last(where: { $0[0] == name }) { Int(option[1]) } else { nil }
        }
        self.init(
            title: String(title),
            defaultValue: number("default"),
            minimum: number("min"),
            maximum: number("max"),
        )
    }

    /// Returns the string representation of the options of the prompt.
    var string: String {
        [
            "title=\(title)",
            defaultValue.map { "default=\($0)" },
            minimum.map { "min=\($0)" },
            maximum.map { "max=\($0)" },
        ].compactMap(\.self).joined(separator: ",")
    }
}

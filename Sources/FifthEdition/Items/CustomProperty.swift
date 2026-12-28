//
//  CustomProperty.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

/// Value of a property that homebrew content has under a name of its own.
///
/// ```swift
/// let customProperties: [String: CustomProperty] = ["Attuned": true, "Favored Animal": "Spider", "Rank": 3]
/// ```
///
/// ## Formatting
/// Use the ``CustomProperty/FormatStyle`` structure to format the value, with any markup that it contains.
public enum CustomProperty: Equatable, Hashable, Sendable {
    /// Something that is true or not.
    case boolean(Bool)

    /// A number.
    case number(Double)

    /// Text.
    case string(String)
}

extension CustomProperty: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let boolean = try? container.decode(Bool.self) {
            // true
            self = .boolean(boolean)
        } else if let number = try? container.decode(Double.self) {
            // 3
            self = .number(number)
        } else {
            // "Spider"
            self = try .string(container.decode(String.self))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case let .boolean(boolean): try container.encode(boolean)
        case let .number(number): try container.encode(number)
        case let .string(string): try container.encode(string)
        }
    }
}

extension CustomProperty: ExpressibleByBooleanLiteral {
    /// Initialize ``boolean(_:)`` from a Boolean literal.
    public init(booleanLiteral value: Bool) {
        self = .boolean(value)
    }
}

extension CustomProperty: ExpressibleByFloatLiteral {
    /// Initialize ``number(_:)`` from a floating-point literal.
    public init(floatLiteral value: Double) {
        self = .number(value)
    }
}

extension CustomProperty: ExpressibleByIntegerLiteral {
    /// Initialize ``number(_:)`` from an integer literal.
    public init(integerLiteral value: Int) {
        self = .number(Double(value))
    }
}

extension CustomProperty: ExpressibleByStringLiteral {
    /// Initialize ``string(_:)`` from a string literal.
    public init(stringLiteral value: String) {
        self = .string(value)
    }
}

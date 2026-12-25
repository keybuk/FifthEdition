//
//  Vehicle+Cargo.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

public extension Vehicle {
    /// How much cargo a vehicle carries.
    enum Cargo: Equatable, Hashable, Sendable {
        /// Human-readable text, such as "crew and passengers' normal gear".
        case special(String)

        /// Weight in tons.
        case tons(Double)
    }
}

extension Vehicle.Cargo: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let tons = try? container.decode(Double.self) {
            // 0.5
            self = .tons(tons)
        } else {
            // "crew and passengers' normal gear"
            self = try .special(container.decode(String.self))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case let .special(text): try container.encode(text)
        case let .tons(tons): try container.encode(tons)
        }
    }
}

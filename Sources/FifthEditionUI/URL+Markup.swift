//
//  URL+Markup.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/18/26.
//

import Foundation

extension URL {
    /// Name of the query item of the URL that holds the value.
    private static let markupQueryName = "value"

    /// Scheme of the URL of a value from markup.
    private static let markupScheme = "fifthedition"

    /// Creates the URL of a link to a value from markup, such as a reference or a roll.
    ///
    /// SwiftUI only responds to a tap on part of a text view when that part has a link, so the text of the value is
    /// given a link with this URL. The URL holds the whole value and opens nothing outside of the app.
    ///
    /// - Parameters:
    ///   - path: Path of the URL, which names the kind of value.
    ///   - value: Value for the URL to hold.
    /// - Returns: `nil` if the value cannot be encoded.
    init?(markupPath path: String, value: some Encodable) {
        let encoder = JSONEncoder()
        encoder.outputFormatting = .sortedKeys
        guard let data = try? encoder.encode(value) else { return nil }

        var components = URLComponents()
        components.scheme = Self.markupScheme
        components.path = path
        components.queryItems = [URLQueryItem(name: Self.markupQueryName, value: String(decoding: data, as: UTF8.self))]
        guard let url = components.url else { return nil }

        self = url
    }

    /// Returns the value from markup that the URL holds.
    /// - Parameters:
    ///   - type: Type of the value.
    ///   - path: Path of the URL for that kind of value.
    /// - Returns: `nil` if the URL is not that of a value of this kind.
    func markupValue<Value: Decodable>(_ type: Value.Type, path: String) -> Value? {
        guard let components = URLComponents(url: self, resolvingAgainstBaseURL: false),
              components.scheme == Self.markupScheme,
              components.path == path,
              let value = components.queryItems?.first(where: { $0.name == Self.markupQueryName })?.value
        else { return nil }

        return try? JSONDecoder().decode(type, from: Data(value.utf8))
    }
}

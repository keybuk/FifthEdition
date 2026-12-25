//
//  MediaHref+URL.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

public extension MediaHref {
    /// Returns the URL of the media.
    ///
    /// A path is appended to the base URL, with any characters that a URL can't hold escaped, and an external URL is
    /// returned as it is:
    /// ```swift
    /// let baseURL = URL(string: "https://example.com/img/")
    /// MediaHref.path("bestiary/MM/Déjà Vu.webp").url(relativeTo: baseURL)
    /// // https://example.com/img/bestiary/MM/D%C3%A9j%C3%A0%20Vu.webp
    /// ```
    ///
    /// - Parameter baseURL: URL of the root of the 5etools image archive, which may be that of a local directory.
    /// - Returns: `nil` if the media is a path and there is no base URL.
    func url(relativeTo baseURL: URL?) -> URL? {
        switch self {
        case let .path(path): baseURL?.appending(path: path)
        case let .url(url): url
        }
    }
}

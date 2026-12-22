//
//  MediaHref.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Foundation

/// Link to media.
public enum MediaHref: Equatable, Hashable, Sendable {
    /// Path relative to the root of the 5etools image archive.
    case path(String)

    /// External URL.
    case url(URL)
}

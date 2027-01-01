//
//  ContentLocation.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

/// Where the data files of a container are found.
///
/// Every path is relative to the root of the 5etools source archive.
///
/// ```swift
/// switch location {
/// case let .indexed(indexPath, basePath):
///     let indexURL = sourceURL.appending(path: indexPath)
///     let indexData = try Data(contentsOf: indexURL)
///     let index = try decoder.decode(Index.self, from: indexData)
///
///     for (source, path) in index.entries {
///         let fileURL = sourceURL.appending(path: basePath).appending(path: path)
///         // ...
///     }
/// case let .shared(path):
///     let fileURL = sourceURL.appending(path: path)
///     // ...
/// }
/// ```
public enum ContentLocation: Equatable, Hashable, Sendable {
    /// One data file for each source, listed in an ``Index``.
    ///
    /// - Parameters:
    ///   - indexPath: Path of the index.
    ///   - basePath: Path of the directory that the filenames in the index are relative to.
    case indexed(indexPath: String, basePath: String)

    /// One data file shared by every source.
    ///
    /// - Parameters:
    ///   - path: Path of the data file.
    case shared(path: String)
}

public extension ContentLocation {
    /// Path of the first file to read: the index when there is one, otherwise the data file.
    var path: String {
        switch self {
        case let .indexed(indexPath, _): indexPath
        case let .shared(path): path
        }
    }
}

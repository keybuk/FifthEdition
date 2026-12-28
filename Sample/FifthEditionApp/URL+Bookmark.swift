//
//  URL+Bookmark.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/28/26.
//

import Foundation

extension URL {
    /// Creates the location of a directory from a bookmark to it.
    ///
    /// The directory can only be read while its security-scoped resource is being accessed.
    /// - Parameter bookmark: Bookmark from ``directoryBookmark()``.
    /// - Returns: `nil` if the directory no longer exists.
    init?(directoryBookmark bookmark: Data) {
        // Looking for the directory shouldn't connect to a server that it was on.
        #if os(macOS)
        let options: BookmarkResolutionOptions = [.withSecurityScope, .withoutMounting, .withoutUI]
        #else
        let options: BookmarkResolutionOptions = [.withoutMounting, .withoutUI]
        #endif

        // A stale bookmark still resolves, and is replaced once the directory has been read.
        var isStale = false
        guard let directory = try? URL(
            resolvingBookmarkData: bookmark,
            options: options,
            bookmarkDataIsStale: &isStale,
        ) else { return nil }
        self = directory
    }

    /// Returns a bookmark to a directory chosen in the Open dialog, which allows it to be read by later launches.
    /// - Returns: Bookmark data.
    /// - Throws: An error if the bookmark can't be created.
    func directoryBookmark() throws -> Data {
        let isAccessing = startAccessingSecurityScopedResource()
        defer {
            if isAccessing {
                stopAccessingSecurityScopedResource()
            }
        }

        // Every bookmark on iOS has a security scope, so there is no option for one.
        #if os(macOS)
        return try bookmarkData(options: [.withSecurityScope, .securityScopeAllowOnlyReadAccess])
        #else
        return try bookmarkData()
        #endif
    }
}

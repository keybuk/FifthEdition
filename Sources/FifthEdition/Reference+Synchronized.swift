//
//  Reference+Synchronized.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/12/26.
//

import Foundation
import RegexBuilder

/// Lock held while creating a reference.
private let referenceLock = NSLock()

extension RegexBuilder.Reference {
    /// Creates a reference while holding a lock shared by every caller.
    ///
    /// Parsers build their references on every call, and are called from many threads at once. Creating them one at
    /// a time keeps the references in a regex distinct, so a match never looks up another reference's capture.
    ///
    /// This works around a bug in Swift's `_StringProcessing` module, where `ReferenceID` takes its value from a
    /// static counter that is read and incremented without synchronization. Two references created in the same call
    /// can be given the same identifier when another thread creates one at the same time. It is fixed by "Make
    /// Reference concurrency safe" (swiftlang/swift-experimental-string-processing#880).
    ///
    /// TODO: Remove this, and go back to `Reference(_:)`, once the toolchain includes that fix.
    /// - Parameter captureType: The type of the captured value.
    /// - Returns: A new reference to a capture of `captureType`.
    static func synchronized(_ captureType: Capture.Type = Capture.self) -> Self {
        referenceLock.withLock {
            Self(captureType)
        }
    }
}

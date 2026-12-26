//
//  CopyableContent.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

/// Content that can be made as a copy of other content.
///
/// A copy takes every property it leaves out from its parent, except those that describe one printing of the
/// content, such as its page or its token, which it takes only when ``Copy/preserve`` holds them.
public protocol CopyableContent {
    /// Identifier that a copy names its parent by, which is ``UID`` for content that has no other.
    associatedtype Identifier: ContentIdentifier = UID

    /// Property that a copy takes from its parent only when ``Copy/preserve`` holds it, with the coding key of the
    /// property as its raw value.
    associatedtype PreservableProperty: RawRepresentable<String>, CaseIterable, Equatable, Hashable, Sendable

    /// Template that a copy may apply to the content, or `Never` when nothing changes it that way.
    associatedtype Template: Equatable, Hashable, Sendable = Never
}

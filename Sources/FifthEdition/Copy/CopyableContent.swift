//
//  CopyableContent.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

/// Content that can be made as a copy of other content.
///
/// A copy takes every property it leaves out from its parent, except those that describe one printing of the
/// content, such as its page or its token, which it takes only when its `_preserve` block names them.
public protocol CopyableContent {
    /// Property that a copy takes from its parent only when `_preserve` names it, with the key of the property in
    /// the data as its raw value.
    associatedtype PreservableProperty: RawRepresentable<String>, CaseIterable, Equatable, Hashable, Sendable
}

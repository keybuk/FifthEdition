//
//  Copy.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import MemberwiseInit

/// Copy of other content, from a `_copy` block.
///
/// A copy names the content it starts from, its parent, by ``uid``. It takes each property it leaves out from the
/// parent, except those of ``CopyableContent/PreservableProperty`` that ``preserve`` doesn't hold, then applies its
/// ``templates`` and its changes. The changes have types that depend on the content, so the content decodes them.
///
/// ## Format
/// A JSON object holding the parent's `name` and `source`, `_templates` as an array of objects each holding a `name`
/// and `source`, and `_preserve` as an object whose keys are the properties to preserve, each `true`, where `"*"`
/// stands for all of them.
@MemberwiseInit(.public)
public struct Copy<Content: CopyableContent>: Equatable, Hashable, Sendable {
    /// Identifier of the parent the copy starts from.
    @Init(label: "_")
    public var uid: UID

    /// Templates the copy applies, in order.
    public var templates: [UID] = []

    /// Properties the copy takes from its parent, which it otherwise leaves out.
    public var preserve: Set<Content.PreservableProperty> = []
}

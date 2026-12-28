//
//  EntriesStyle.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import SwiftUI

/// Displays the text within a view in the style of a block of entries.
private struct EntriesStyleModifier: ViewModifier {
    /// Font of the text around the block, or `nil` for the default.
    @Environment(\.font) private var font

    /// Style of the block, or `nil` when it doesn't have one.
    let style: Entry.Entries.Style?

    func body(content: Content) -> some View {
        if style == .centered {
            content
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)
        } else if style == .italic {
            content
                .italic()
        } else if style == .smallCaps {
            content
                .font((font ?? .body).lowercaseSmallCaps())
        } else {
            content
        }
    }
}

extension View {
    /// Displays the text within this view in the style of a block of entries.
    ///
    /// Centered text fills the width it is given. A style that isn't known makes no difference.
    ///
    /// - Parameter style: Style of the block, or `nil` when it doesn't have one.
    func entriesStyle(_ style: Entry.Entries.Style?) -> some View {
        modifier(EntriesStyleModifier(style: style))
    }
}

#Preview {
    ScrollView {
        EntryView(
            .entries(.init(name: "Credits",
                           entries: ["Written by a {@b Bard}.", "Illustrated by another."],
                           style: .centered)),
            .entries(.init(entries: ["Clouds of purple and red shroud the sky above the mountains."], style: .italic)),
            .insetReadaloud(.init(entries: ["I am Medomai, ageless and deathless.", "I did foretell the fall."],
                                  style: .smallCaps)),
            .inset(.init(name: "Fun Sidekick Ideas", entries: [
                "A list keeps its own alignment, and a quote doesn't.",
                .quote(.init(entries: ["Never trust a mimic."], by: ["Volothamp Geddarm"])),
                .list(.init(items: ["A childhood pet that has never been away from home.", "Someone you rescued."])),
            ], style: .centered)),
            .entries(.init(entries: ["No style."])),
        )
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    .textSelection(.enabled)
    .tint(.legacyStatBlock)
    .frame(width: 400, height: 500)
    .padding()
}

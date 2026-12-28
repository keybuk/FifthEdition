//
//  EntryBlock.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import FifthEdition
import SwiftUI

/// View displaying a block of entries, with its heading.
///
/// The depth of the block decides how the heading is displayed. Above ``EntryDepth/inline`` the heading has a line
/// of its own, and at that depth it runs in to the first paragraph of the block. The entries of the block are
/// displayed at the next depth. The style of the block applies to both.
struct EntryBlock: View {
    /// Depth of the entries, from the environment.
    @Environment(\.entryDepth) private var environmentDepth

    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Block of entries to display.
    private let block: Entry.Entries

    /// Depth of the block, when it is not that of the environment.
    private let explicitDepth: EntryDepth?

    /// Depth of the block.
    private var depth: EntryDepth {
        explicitDepth ?? environmentDepth
    }

    /// Creates a view displaying a block of entries.
    /// - Parameters:
    ///   - block: Block of entries to display.
    ///   - depth: Depth of the block, when it is not that of the environment.
    init(_ block: Entry.Entries, depth: EntryDepth? = nil) {
        self.block = block
        explicitDepth = depth
    }

    var body: some View {
        EntryStack {
            if let name = block.name {
                if depth < .inline {
                    Text(markup: name, style: markupStyle, locale: locale)
                        .font(font(for: depth))
                        .foregroundStyle(.tint)

                    entries(block.entries)
                } else {
                    let heading = Text(heading: name, style: markupStyle, locale: locale)
                        .bold()
                        .italic()

                    // The heading is joined to the first entry when that is text.
                    if let first = block.entries.first, first.isText {
                        Text("\(heading) \(entry: first, style: markupStyle, locale: locale)", bundle: .module)

                        entries(Array(block.entries.dropFirst()))
                    } else {
                        heading

                        entries(block.entries)
                    }
                }
            } else {
                EntryView(block.entries)
            }
        }
        .entriesStyle(block.style)
        .entryDepth(depth.next)
    }

    /// Returns the view of the entries below the heading.
    ///
    /// There is no view when there are no entries, because the stack would leave a space for it.
    ///
    /// - Parameter entries: Entries to display.
    @ViewBuilder
    private func entries(_ entries: [Entry]) -> some View {
        if !entries.isEmpty {
            EntryView(entries)
        }
    }

    /// Returns the font for a heading that has a line of its own.
    /// - Parameter depth: Depth of the block.
    private func font(for depth: EntryDepth) -> Font {
        switch depth {
        case .section: .title.lowercaseSmallCaps()
        case .title: .title2.lowercaseSmallCaps()
        case .subtitle, .inline: .title3
        }
    }
}

#Preview {
    ScrollView {
        VStack(alignment: .leading, spacing: 16) {
            EntryBlock(.init(name: "Combat", entries: [
                "A typical combat encounter is a clash between two sides.",
            ]), depth: .section)

            EntryBlock(.init(name: "The Order of Combat", entries: [
                "A combat encounter begins when the DM says so.",
            ]), depth: .title)

            EntryBlock(.init(name: "Surprise", entries: [
                "If a combatant is surprised, they have {@b Disadvantage} on their Initiative roll.",
            ]), depth: .subtitle)

            EntryBlock(.init(name: "Invisible Combatants", entries: [
                "A creature that is {@condition invisible|XPHB} isn't surprised by default.",
                "The DM decides who might be surprised.",
            ]), depth: .inline)

            EntryBlock(.init(name: "Is Anyone Hiding?", entries: [
                .entries(.init(entries: ["A heading has a line of its own when the first entry is not text."])),
            ]), depth: .inline)

            EntryBlock(.init(entries: [
                "A block of entries without a name has no heading.",
            ]))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .padding()
}

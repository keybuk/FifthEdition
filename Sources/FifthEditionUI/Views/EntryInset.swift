//
//  EntryInset.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition
import SwiftUI

/// View displaying a block of entries set apart in a box, with its heading.
///
/// The heading of the box is the name of the block. A box given a title has that before the name, as the box of a
/// variant does, and is headed by the title alone when the block has no name. The entries of the block are displayed
/// at ``EntryDepth/inline``.
///
/// The style of the block applies to both its heading and its entries, and that of a comic has the entries beside
/// pictures of who says them.
///
/// A box has a rule along its top and bottom edges, or along the edges it is given, as a box of text to be read aloud
/// has along all of them.
///
/// The box and its heading use the active ``tint(_:)`` color.
struct EntryInset: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Block of entries to display.
    private let block: Entry.Entries

    /// Edges of the box that have a rule along them.
    private let edges: Edge.Set

    /// Title displayed before the name of the block.
    private let title: LocalizedStringKey?

    /// Creates a view displaying a block of entries in a box.
    /// - Parameters:
    ///   - block: Block of entries to display.
    ///   - title: Title displayed before the name of the block.
    ///   - edges: Edges of the box that have a rule along them.
    init(_ block: Entry.Entries, title: LocalizedStringKey? = nil, edges: Edge.Set = .vertical) {
        self.block = block
        self.edges = edges
        self.title = title
    }

    var body: some View {
        EntryStack {
            if let heading {
                heading
                    .font(.title3.lowercaseSmallCaps())
                    .bold()
                    .foregroundStyle(.tint)
            }

            if block.style == .comicSpeaker {
                EntryComic(block.entries)
            } else {
                EntryView(block.entries)
            }
        }
        .entriesStyle(block.style)
        .entryDepth(.inline)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(.tint.opacity(0.1))
        .overlay(alignment: .top) { rule(along: .top) }
        .overlay(alignment: .bottom) { rule(along: .bottom) }
        .overlay(alignment: .leading) { rule(along: .leading) }
        .overlay(alignment: .trailing) { rule(along: .trailing) }
    }

    /// Heading of the box, or `nil` when it has neither a title nor a name.
    private var heading: Text? {
        switch (title, block.name) {
        case let (title?, name?):
            Text("\(Text(title, bundle: .module)): \(markup: name, style: markupStyle, locale: locale)",
                 bundle: .module)
        case let (title?, nil):
            Text(title, bundle: .module)
        case let (nil, name?):
            Text(markup: name, style: markupStyle, locale: locale)
        case (nil, nil):
            nil
        }
    }

    /// Returns the rule along an edge of the box, when it has one.
    /// - Parameter edge: Edge of the box.
    @ViewBuilder
    private func rule(along edge: Edge) -> some View {
        if edges.contains(Edge.Set(edge)) {
            let isHorizontal = edge == .top || edge == .bottom
            Rectangle()
                .fill(.tint)
                .frame(width: isHorizontal ? nil : 2, height: isHorizontal ? 2 : nil)
        }
    }
}

#Preview("Inset") {
    ScrollView {
        EntryInset(.init(name: "Hag Covens", entries: [
            .string("When hags must work together, they form covens, in spite of their selfish natures. A coven is "
                + "made up of hags of any type, all of whom are equals within the group."),
            .entries(.init(name: "Hag Eye", entries: [
                .string("A hag coven can craft a magic item called a hag eye, which is made from a real eye coated "
                    + "in varnish and often fitted to a pendant or other wearable item."),
            ])),
        ]))
    }
    .textSelection(.enabled)
    .tint(.legacyStatBlock)
    .padding()
}

#Preview("Read Aloud") {
    ScrollView {
        EntryInset(.init(entries: [
            .string("The air grows colder as the stairs descend. Somewhere below, water drips onto stone, and "
                + "something else drips onto something softer."),
            "A door of black iron stands at the bottom, slightly open.",
        ]), edges: .all)
    }
    .textSelection(.enabled)
    .tint(.legacyStatBlock)
    .padding()
}

#Preview("Variant") {
    ScrollView {
        EntryInset(.init(name: "Yugoloth Summoning", entries: [
            "Some yugoloths have an action option that allows them to summon other yugoloths.",
            .entries(.init(name: "Summon Yugoloth (1/Day)", entries: [
                "The yugoloth attempts a magical summoning.",
                .string("An arcanaloth has a {@chance 40|40 percent|40% summoning chance} chance of summoning one "
                    + "arcanaloth."),
            ])),
        ]), title: "Variant")
    }
    .textSelection(.enabled)
    .tint(.legacyStatBlock)
    .padding()
}

#Preview("Variant (No Name)") {
    ScrollView {
        EntryInset(.init(entries: [
            "Some yugoloths have an action option that allows them to summon other yugoloths.",
        ]), title: "Variant")
    }
    .textSelection(.enabled)
    .tint(.legacyStatBlock)
    .padding()
}

#Preview("Variant (Inner and Sub)") {
    ScrollView {
        VStack(alignment: .leading, spacing: 16) {
            EntryInset(.init(name: "Quori Vessel", entries: [
                .string("The Inspired are vessels for quori spirits, allowing the quori to manifest a portion of "
                    + "their power while the vessel is possessed."),
                .variantInner(.init(name: "Hashalaq", entries: [
                    .entries(.init(name: "Suggestion (3/Day)", entries: [
                        .string("The Inspired can cast the {@spell suggestion} spell (spell save {@dc 13}), "
                            + "requiring no material components."),
                    ])),
                ])),
                .variantInner(.init(name: "Kalaraq", entries: [
                    .entries(.init(name: "All Around Vision", entries: [
                        "The Inspired can't be {@status surprised}.",
                    ])),
                ])),
            ]), title: "Variant")

            EntryInset(.init(name: "Satyr Pipes", entries: [
                "A satyr might carry panpipes that it can play to create magical effects.",
                .entries(.init(name: "Panpipes", entries: [
                    .string("The satyr plays its pipes and chooses one of the following magical effects: a "
                        + "charming melody, a frightening strain, or a gentle lullaby."),
                    .variantSub(.init(name: "Charming Melody", entries: [
                        "The creature is {@condition charmed} by the satyr for 1 minute.",
                    ])),
                    .variantSub(.init(name: "Frightening Strain", entries: [
                        "The creature is {@condition frightened} for 1 minute.",
                    ])),
                ])),
            ]), title: "Variant")
        }
    }
    .textSelection(.enabled)
    .tint(.legacyStatBlock)
    .padding()
}

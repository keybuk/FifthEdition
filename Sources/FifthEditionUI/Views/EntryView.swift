//
//  EntryView.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import FifthEdition
import SwiftUI

/// View displaying entries.
///
/// An ``EntryView`` displays one or more entries as paragraphs, in the format used by the books. Entries of text
/// are displayed with their inline markup, and each other type of entry by a view for that type, which displays the
/// entries it contains in the same way.
///
/// ```swift
/// EntryView(spell.entries)
/// EntryView("The target takes {@damage 2d6} fire damage.")
/// ```
///
/// ## Styling
/// Headings use the active ``tint(_:)`` color, and inline markup is displayed in the style set by
/// ``SwiftUICore/View/markupStyle(_:)``.
///
/// The headings of the first level of entries are displayed for the depth set by
/// ``SwiftUICore/View/entryDepth(_:)``.
///
/// The formulas for save DCs and attack modifiers are displayed in the format style set by
/// ``SwiftUICore/View/abilityFormulaStyle(_:)``.
///
/// The pictures of images are displayed by the view set by ``SwiftUICore/View/entryImage(content:)``, without which
/// only their titles and credits are. The content of statblocks that refer to it is displayed by the
/// view set by ``SwiftUICore/View/entryStatblock(content:)``, without which their names are.
///
/// The features and feats that entries refer to are displayed by the views set by
/// ``SwiftUICore/View/entryClassFeature(content:)``, ``SwiftUICore/View/entryFeat(content:)``,
/// ``SwiftUICore/View/entryOptionalFeature(content:)``, and ``SwiftUICore/View/entrySubclassFeature(content:)``,
/// without which their names are.
public struct EntryView: View {
    /// Provider of the view displaying class features.
    @Environment(\.entryClassFeature) private var entryClassFeature

    /// Provider of the view displaying feats.
    @Environment(\.entryFeat) private var entryFeat

    /// Provider of the view displaying optional features.
    @Environment(\.entryOptionalFeature) private var entryOptionalFeature

    /// Provider of the view displaying subclass features.
    @Environment(\.entrySubclassFeature) private var entrySubclassFeature

    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Entries to display.
    private let entries: [Entry]

    /// Creates a view of entries.
    ///
    /// - Parameter entries: Entries to display.
    public init(_ entries: Entry...) {
        self.entries = entries
    }

    /// Creates a view of an array of entries.
    ///
    /// - Parameter entries: Entries to display.
    public init(_ entries: [Entry]) {
        self.entries = entries
    }

    public var body: some View {
        EntryStack {
            ForEach(entries.indices, id: \.self) { index in
                view(for: entries[index])
            }
        }
        .idealHeight()
    }

    /// Returns the view that displays an entry.
    /// - Parameter entry: Entry to display.
    /// - Returns: Text for an entry that is all text, and otherwise the view for its kind of entry.
    @ViewBuilder
    private func view(for entry: Entry) -> some View {
        if entry.isText {
            Text("\(entry: entry, style: markupStyle, locale: locale)", bundle: .module)
        } else {
            switch entry {
            case let .abilityAttackMod(formula):
                EntryAbilityFormula(formula, kind: .attackModifier)
            case let .abilityDc(formula):
                EntryAbilityFormula(formula, kind: .difficultyClass)
            case let .abilityGeneric(formula):
                EntryAbilityGeneric(formula)
            case let .actions(block):
                EntryBlock(block, depth: .inline)
            case let .section(block):
                EntryBlock(block, depth: .section)
            case let .entries(block):
                EntryBlock(block)
            case let .quote(quote):
                EntryQuote(quote)
            case let .inline(block), let .inlineBlock(block):
                // Inline entries that are not all text are displayed as paragraphs.
                EntryView(block.entries)
            case let .ingredient(ingredient):
                EntryView(ingredient.entry)
            case let .options(options):
                EntryOptions(options)
            case let .list(list):
                EntryList(list)
            case let .item(item):
                EntryItem(item)
            case let .itemSub(item):
                EntryItem(item, isSub: true)
            case let .itemSpell(item):
                EntryItem(item)
            case let .spellcasting(spellcasting):
                EntrySpellcasting(spellcasting)
            case let .table(table):
                EntryTable(table)
            case let .tableGroup(group):
                ForEach(group.tables.indices, id: \.self) { index in
                    EntryTable(group.tables[index])
                }
            case let .image(image):
                EntryImage(image)
            case let .gallery(gallery):
                EntryGallery(gallery)
            case let .flowchart(flowchart):
                EntryFlowchart(flowchart)
            case let .flowBlock(block):
                EntryFlowBlock(block)
            case let .statblock(statblock):
                EntryStatblock(statblock)
            case let .statblockInline(statblock):
                EntryStatblockInline(statblock)
            case let .inset(block):
                EntryInset(block)
            case let .insetReadaloud(block):
                EntryInset(block, edges: .all)
            case let .variant(block):
                EntryInset(block, title: "Variant")
            case let .variantInner(block):
                EntryBlock(block, depth: .subtitle)
            case let .variantSub(block):
                EntryBlock(block, depth: .inline)
            case let .wrapper(wrapper):
                EntryView((wrapper.wrapped.map { [$0] } ?? []) + wrapper.wrappeds)
            case let .refClassFeature(feature):
                if let entryClassFeature {
                    entryClassFeature(feature)
                } else {
                    EntryReference(feature.displayName, reference: feature.reference)
                }
            case let .refFeat(feat):
                if let entryFeat {
                    entryFeat(feat)
                } else {
                    EntryReference(feat.displayName, reference: feat.reference)
                }
            case let .refOptionalFeature(feature):
                if let entryOptionalFeature {
                    entryOptionalFeature(feature)
                } else {
                    EntryReference(feature.displayName, reference: feature.reference)
                }
            case let .refSubclassFeature(feature):
                if let entrySubclassFeature {
                    entrySubclassFeature(feature)
                } else {
                    EntryReference(feature.displayName, reference: feature.reference)
                }
            case .hr:
                Divider()
                    .background(.tint)
            default:
                // TODO: display the other types of entry.
                EmptyView()
            }
        }
    }
}

#Preview {
    ScrollView {
        EntryView(
            .section(.init(name: "Combat", entries: [
                "A typical combat encounter is a clash between two sides.",
                .entries(.init(name: "The Order of Combat", entries: [
                    "A combat encounter begins when the DM says so.",
                    .entries(.init(name: "Surprise", entries: [
                        "If a combatant is surprised, they have {@b Disadvantage} on their Initiative roll.",
                        .entries(.init(name: "Invisible Combatants", entries: [
                            "A creature that is {@condition invisible|XPHB} isn't surprised by default.",
                            "The DM decides who might be surprised.",
                        ])),
                        .entries(.init(name: "Is Anyone Hiding?", entries: [
                            .inline(.init(entries: ["Compare ", 15, " to each Passive Perception."])),
                        ])),
                    ])),
                ])),
                .hr,
                .entries(.init(entries: [
                    "A block of entries without a name has no heading.",
                ])),
            ])),
        )
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .padding()
}

#Preview("With Actions") {
    ScrollView {
        EntryView([
            "Before it can be fired, it must be loaded and aimed.",
            .actions(.init(name: "Bolt", entries: [
                .attack(.init(
                    attackType: .ranged,
                    attackEntries: ["{@hit 6} to hit, range 120/480 ft., one target."],
                    hitEntries: ["16 ({@damage 3d10}) piercing damage."],
                )),
                "It must then be loaded again.",
            ])),
        ])
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .padding()
}

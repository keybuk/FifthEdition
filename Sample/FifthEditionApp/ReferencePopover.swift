//
//  ReferencePopover.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// Modifies a view so that a reference tapped in its markup shows its content in a popover.
private struct ReferencePopoverModifier: ViewModifier {
    /// Content that references are looked up in.
    @Environment(Library.self) private var library

    /// What the window is displaying.
    @Environment(Navigation.self) private var navigation

    /// Where the popover is attached, which is where the reference was tapped.
    @State private var anchor: PopoverAttachmentAnchor = .rect(.bounds)

    /// Content of the reference that was tapped, or `nil` when there is no popover.
    @State private var opened: ReferencedContent?

    /// Gives the content an action for references that shows the popover.
    /// - Parameter content: View to modify.
    /// - Returns: Modified view.
    func body(content: Content) -> some View {
        content
            .onOpenReference { reference, location in
                anchor = if let location {
                    .rect(.rect(CGRect(origin: location, size: .zero)))
                } else {
                    .rect(.bounds)
                }
                opened = library.content(for: reference)
            }
            .popover(item: $opened, attachmentAnchor: anchor) { content in
                ScrollView {
                    detail(for: content)
                }
                // Without its own identity, content that replaces another starts where that was scrolled to.
                .id(content)
                .frame(width: 400)
                .frame(maxHeight: 480)
                // Without a fixed size, the popover keeps its height when its content is replaced.
                .fixedSize(horizontal: false, vertical: true)
                .presentationCompactAdaptation(.popover)
            }
    }

    /// Returns the view of the content of a reference.
    /// - Parameter content: Content to display.
    /// - Returns: Rules, or a button that opens the content in the window.
    @ViewBuilder
    private func detail(for content: ReferencedContent) -> some View {
        switch content {
        case let .action(rules): button(opening: content, label: RulesDetail(RulesEntry(rules)))
        case let .condition(rules): rulesDetail(RulesEntry(rules))
        case let .creature(creature): button(opening: content, label: CreatureDetail(creature: creature))
        case let .disease(rules): rulesDetail(RulesEntry(rules))
        case let .language(rules): button(opening: content, label: RulesDetail(RulesEntry(rules)))
        case let .rule(rule): button(opening: content, label: RulesDetail(RulesEntry(rule)))
        case let .sense(rules): rulesDetail(RulesEntry(rules))
        case let .skill(rules): rulesDetail(RulesEntry(rules))
        case let .spell(spell): button(opening: content, label: SpellDetail(spell: spell))
        case let .status(rules): rulesDetail(RulesEntry(rules))
        }
    }

    /// Returns a view of rules, in which a tapped reference replaces the content of the popover.
    /// - Parameter rules: View of the rules.
    /// - Returns: View of the rules, with actions for the rolls and references in them.
    private func rulesDetail(_ rules: RulesEntry) -> some View {
        rules
            .rollPopover(dice: \.dice)
            .onOpenReference { reference in
                if let content = library.content(for: reference) {
                    opened = content
                }
            }
            .tint(.statBlock)
            .popoverContent()
    }

    /// Returns a button that closes the popover and opens its content in the window.
    /// - Parameters:
    ///   - content: Content to open.
    ///   - label: View of the content.
    /// - Returns: Button with the view of the content as its label.
    private func button(opening content: ReferencedContent, label: some View) -> some View {
        Button {
            opened = nil
            navigation.open(content)
        } label: {
            label
                .textSelection(.disabled)
                .popoverContent()
                // Covers the links in the text, so that a tap anywhere is one on the button.
                .overlay { Color.clear.contentShape(.rect) }
        }
        .buttonStyle(.plain)
    }
}

private extension View {
    /// Lays out this view as the content of the popover.
    /// - Returns: Modified view.
    func popoverContent() -> some View {
        // Without a fixed size, the last line of some list items is truncated.
        fixedSize(horizontal: false, vertical: true)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
    }
}

extension View {
    /// Shows the content of the references tapped in the markup within this view in a popover.
    ///
    /// Tapping content that has a tab, such as a creature, in the popover opens it in the window. References to
    /// content that isn't in the ``Library`` of the environment are ignored.
    /// - Returns: Modified view.
    func referencePopover() -> some View {
        modifier(ReferencePopoverModifier())
    }
}

#Preview {
    Text(markup: "The mage casts {@spell fireball|XPHB}.", style: .default)
        .referencePopover()
        .padding()
        .environment(Library())
        .environment(Navigation())
}

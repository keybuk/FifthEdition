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

    /// Opens this popover once any other has closed.
    @Environment(PopoverQueue.self) private var popovers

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
                popovers.open {
                    anchor = if let location {
                        .rect(.rect(CGRect(origin: location, size: .zero)))
                    } else {
                        .rect(.bounds)
                    }
                    opened = library.content(for: reference)
                }
            }
            .popover(item: $opened, attachmentAnchor: anchor) { content in
                ScrollView {
                    detail(for: content)
                }
                // Without its own identity, content that replaces another starts where that was scrolled to.
                .id(content)
                .frame(idealWidth: 400, maxWidth: 400, maxHeight: 480)
                #if os(macOS)
                // Without a fixed size, the popover keeps its height when its content is replaced.
                .fixedSize()
                #endif
                .presentationCompactAdaptation(.popover)
                .onAppear { popovers.didOpen() }
                .onDisappear { popovers.didClose() }
            }
    }

    /// Returns the view of the content of a reference.
    /// - Parameter content: Content to display.
    /// - Returns: Button that opens the content in the window.
    @ViewBuilder
    private func detail(for content: ReferencedContent) -> some View {
        switch content {
        case let .action(rules): button(opening: content, label: RulesDetail(RulesEntry(rules)))
        case let .background(background): button(opening: content, label: BackgroundDetail(background: background))
        case let .characterOption(option): button(opening: content, label: CharacterOptionDetail(option: option))
        case let .condition(rules): button(opening: content, label: RulesDetail(RulesEntry(rules)))
        case let .creature(creature): button(opening: content, label: CreatureDetail(creature: creature))
        case let .disease(rules): button(opening: content, label: RulesDetail(RulesEntry(rules)))
        case let .feat(feat): button(opening: content, label: FeatDetail(feat: feat))
        case let .hazard(hazard): button(opening: content, label: HazardDetail(hazard: hazard))
        case let .item(item): button(opening: content, label: ItemDetail(item: item))
        case let .itemMastery(itemMastery): button(opening: content, label: RulesDetail(RulesEntry(itemMastery)))
        case let .itemProperty(itemProperty): button(opening: content, label: RulesDetail(RulesEntry(itemProperty)))
        case let .language(rules): button(opening: content, label: RulesDetail(RulesEntry(rules)))
        case let .legendaryGroup(legendaryGroup): button(
                opening: content,
                label: LegendaryGroupDetail(legendaryGroup: legendaryGroup),
            )
        case let .object(object): button(opening: content, label: ObjectDetail(object: object))
        case let .optionalFeature(feature): button(opening: content, label: OptionalFeatureDetail(feature: feature))
        case let .rule(rule): button(opening: content, label: RulesDetail(RulesEntry(rule)))
        case let .sense(rules): button(opening: content, label: RulesDetail(RulesEntry(rules)))
        case let .skill(rules): button(opening: content, label: RulesDetail(RulesEntry(rules)))
        case let .species(species): button(opening: content, label: SpeciesDetail(species: species))
        case let .spell(spell): button(opening: content, label: SpellDetail(spell: spell))
        case let .status(rules): button(opening: content, label: RulesDetail(RulesEntry(rules)))
        case let .table(table): button(opening: content, label: TableDetail(table: table))
        case let .trap(trap): button(opening: content, label: TrapDetail(trap: trap))
        case let .vehicle(vehicle): button(opening: content, label: VehicleDetail(vehicle: vehicle))
        case let .vehicleUpgrade(upgrade): button(
                opening: content,
                label: VehicleUpgradeDetail(vehicleUpgrade: upgrade),
            )
        }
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
    /// Tapping the content in the popover opens it in the window. References to content that isn't in the
    /// ``Library`` of the environment are ignored.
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
        .environment(PopoverQueue())
}

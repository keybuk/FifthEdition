//
//  StatblockFrame.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition
import SwiftUI

/// View displaying the content of a statblock, set apart from the text around it.
///
/// The content of a statblock that is collapsible has a button with its title, and is only created once that opens it.
///
/// The border has a neutral color, since the content may use a different ``tint(_:)`` from the text around it.
struct StatblockFrame<Content: View>: View {
    /// Titles of the statblocks that have been opened, when the surrounding view keeps track of them.
    @Environment(\.expandedStatblocks) private var expandedStatblocks

    /// Whether the content is displayed, when the surrounding view doesn't keep track of it.
    @State private var _isExpanded = false

    /// Content of the statblock.
    private let content: () -> Content

    /// Whether the statblock has a border.
    private let hasBorder: Bool

    /// Whether the statblock has a button that displays or hides its content.
    private let isCollapsible: Bool

    /// Whether the content of a collapsible statblock is displayed.
    private var isExpanded: Bool {
        expandedStatblocks?.wrappedValue.contains(title) ?? _isExpanded
    }

    /// Style of the statblock, or `nil` when it has none.
    private let style: Entry.Statblock.Style?

    /// Title of the button.
    private let title: String

    /// Creates a view displaying the content of a statblock.
    /// - Parameters:
    ///   - title: Title of the button that displays or hides the content.
    ///   - style: Style of the statblock, or `nil` when it has none.
    ///   - isCollapsible: Whether the statblock has a button that displays or hides its content, which begins hidden.
    ///   - hasBorder: Whether the statblock has a border.
    ///   - content: Content of the statblock.
    init(
        _ title: String,
        style: Entry.Statblock.Style?,
        isCollapsible: Bool,
        hasBorder: Bool,
        @ViewBuilder content: @escaping () -> Content,
    ) {
        self.title = title
        self.style = style
        self.isCollapsible = isCollapsible
        self.hasBorder = hasBorder
        self.content = content
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            if isCollapsible {
                disclosureButton
            }

            if !isCollapsible || isExpanded {
                content()
            }
        }
        .idealHeight()
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(hasBorder ? 12 : 0)
        .overlay {
            if hasBorder {
                RoundedRectangle(cornerRadius: 8)
                    .strokeBorder(.secondary.opacity(0.5))
                    .allowsHitTesting(false)
            }
        }
        .frame(maxWidth: style == .narrow ? 400 : .infinity)
    }

    /// Button with the title of the statblock, which displays or hides its content.
    private var disclosureButton: some View {
        Button {
            toggle()
        } label: {
            HStack(alignment: .firstTextBaseline) {
                // The title is not a link here, since a tap on it is for the button.
                Text(verbatim: title)
                    .bold()
                Spacer()
                Image(systemName: "chevron.forward")
                    .rotationEffect(isExpanded ? .degrees(90) : .zero)
                    .foregroundStyle(.secondary)
                    .accessibilityHidden(true)
            }
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityValue(isExpanded ? Text("Expanded", bundle: .module) : Text("Collapsed", bundle: .module))
    }

    /// Displays the content if it is hidden, and hides it if it is displayed.
    private func toggle() {
        if let expandedStatblocks {
            expandedStatblocks.wrappedValue.formSymmetricDifference([title])
        } else {
            _isExpanded.toggle()
        }
    }
}

#Preview {
    ScrollView {
        VStack(alignment: .leading, spacing: 16) {
            StatblockFrame("Goblin", style: nil, isCollapsible: false, hasBorder: true) {
                Text(verbatim: "The rest of the statblock is left to the imagination of the reader.")
            }

            StatblockFrame("Potion of Mana", style: .narrow, isCollapsible: true, hasBorder: true) {
                Text(verbatim: "Restores an amount of mana, for those who have any.")
            }

            StatblockFrame("Knight", style: .inset, isCollapsible: false, hasBorder: false) {
                Text(verbatim: "A knight without a border, and so without a kingdom.")
            }
        }
    }
    .padding()
}

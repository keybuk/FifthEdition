//
//  ReferencePopover.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// Modifies a view so that a reference tapped in its markup shows its content in a popover, or opens the class, or the
/// chapter of a book or adventure, in the window.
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

    /// Book or adventure that the content is the text of, or `nil` when it is other content.
    let text: (any PublishedCorpus)?

    /// Gives the content an action for references that shows the popover.
    /// - Parameter content: View to modify.
    /// - Returns: Modified view.
    func body(content: Content) -> some View {
        content
            .onOpenReference { reference, location in
                // A chapter or class is much too long for a popover.
                if let location = library.location(of: reference, in: text) {
                    opened = nil
                    navigation.open(location)
                    return
                }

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
                    button(opening: content)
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

    /// Returns a button that closes the popover and opens its content in the window.
    /// - Parameter content: Content to open.
    /// - Returns: Button with the view of the content as its label.
    private func button(opening content: ReferencedContent) -> some View {
        Button {
            opened = nil
            navigation.open(content)
        } label: {
            ReferencedContentDetail(content)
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
    /// Tapping the content in the popover opens it in the window. A reference to a class, book, or adventure opens
    /// there without a popover. References to content that isn't in the ``Library`` of the environment are ignored.
    /// - Parameter text: Book or adventure that this is the text of, which references to its areas are looked up in.
    /// - Returns: Modified view.
    func referencePopover(in text: (any PublishedCorpus)? = nil) -> some View {
        modifier(ReferencePopoverModifier(text: text))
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

//
//  EntryStack.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import SwiftUI

/// Vertical stack of paragraphs, aligned as the lines of their text are.
///
/// SwiftUI aligns the lines of a paragraph with `multilineTextAlignment(_:)`, but not a paragraph of a single line
/// within its stack, which this does for the same alignment.
struct EntryStack<Content: View>: View {
    /// Alignment of the lines of text.
    @Environment(\.multilineTextAlignment) private var multilineTextAlignment

    /// Paragraphs to display.
    private let content: Content

    /// Space between paragraphs.
    private let spacing: CGFloat

    /// Creates a stack of paragraphs.
    /// - Parameters:
    ///   - spacing: Space between paragraphs.
    ///   - content: Paragraphs to display.
    init(spacing: CGFloat = 8, @ViewBuilder content: () -> Content) {
        self.content = content()
        self.spacing = spacing
    }

    var body: some View {
        VStack(alignment: multilineTextAlignment.horizontalAlignment, spacing: spacing) {
            content
        }
    }
}

#Preview {
    HStack(alignment: .top, spacing: 32) {
        ForEach(TextAlignment.allCases, id: \.self) { alignment in
            EntryStack {
                Text(verbatim: "A paragraph that is long enough to need more than one line.")
                Text(verbatim: "One line.")
            }
            .multilineTextAlignment(alignment)
        }
    }
    .frame(width: 500)
    .padding()
}

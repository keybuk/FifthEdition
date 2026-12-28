//
//  AdventureEntries.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import SwiftUI

/// View displaying the text of a chapter of an adventure.
///
/// An ``AdventureEntries`` view displays the text of one entry in the adventure's table of contents, with its
/// heading. It displays nothing until the text of the adventure has been read.
///
/// Chapters are long, so only the part that is on the screen is created. Place the view within a `ScrollView`, and not
/// within another stack that needs its height, such as one with other text beside it.
///
/// ## Scrolling
/// Each heading, paragraph, and other entry of the chapter is identified by its index path, as given by
/// `Entry.indexPath(ofSection:index:)` and `Entry.indexPath(ofEntryWithID:)`, so a scroll view can go to any of them:
/// ```swift
/// ScrollViewReader { proxy in
///     ScrollView {
///         AdventureEntries(adventure: adventure, chapter: 1)
///     }
///     .onAppear {
///         if let indexPath = adventure.entries[1].indexPath(ofSection: "Treasure") {
///             proxy.scrollTo(indexPath, anchor: .top)
///         }
///     }
/// }
/// ```
///
/// An index path that isn't unwrapped is not the same as the identifier, and doesn't scroll anywhere. The same
/// identifiers work with `scrollPosition(id:)`.
///
/// ## Styling
/// The text follows the styling of ``EntryView``: headings use the active ``tint(_:)`` color, and inline markup is
/// displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
///
/// The pictures of images are displayed by the view set by ``SwiftUICore/View/entryImage(content:)``, and the
/// content of stat blocks by that set by ``SwiftUICore/View/entryStatblock(content:)``.
public struct AdventureEntries: View {
    /// Adventure to display a chapter of.
    private let adventure: Adventure

    /// Index of the chapter.
    private let chapter: Int

    /// Creates a view of the text of a chapter.
    ///
    /// - Parameters:
    ///   - adventure: Adventure to display a chapter of.
    ///   - chapter: Index of the chapter in the adventure's `contents` and `entries`.
    public init(adventure: Adventure, chapter: Int) {
        self.adventure = adventure
        self.chapter = chapter
    }

    public var body: some View {
        if adventure.entries.indices.contains(chapter) {
            ChapterEntries(adventure.entries[chapter])
                // Another chapter has different rows with the same index paths.
                .id([adventure.id, String(chapter)])
        }
    }
}

#Preview {
    @Previewable @State var chapter = 0

    let adventure = Adventure(
        name: "Rats in the Cellar",
        id: "RitC",
        source: "RitC",
        group: .homebrew,
        published: .now,
        level: .range(1...2),
        storyline: .init(rawValue: "Vermin"),
        contents: [Contents("The Cellar"), Contents("The Sewer")],
        entries: ["The Cellar", "The Sewer"].map { name in
            .section(.init(name: name, entries: (1...50).map { room in
                .entries(.init(name: "\(room). Room", entries: ["There are \(room) rats here."]))
            } + [
                .entries(.init(name: "Treasure", entries: ["12 cp, and a cheese."])),
            ]))
        },
    )

    VStack {
        Picker(selection: $chapter) {
            ForEach(adventure.contents.indices, id: \.self) { index in
                Text(verbatim: adventure.contents[index].name)
                    .tag(index)
            }
        } label: {
            Text(verbatim: "Chapter")
        }

        ScrollViewReader { proxy in
            ScrollView {
                AdventureEntries(adventure: adventure, chapter: chapter)
                    .padding()
            }

            Button {
                if let indexPath = adventure.entries[chapter].indexPath(ofSection: "Treasure") {
                    proxy.scrollTo(indexPath, anchor: .top)
                }
            } label: {
                Text(verbatim: "Treasure")
            }
        }
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .frame(width: 400, height: 500)
    .padding()
}

//
//  AdventureContents.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import SwiftUI

/// View displaying the table of contents of an adventure.
///
/// An ``AdventureContents`` view displays a line for each chapter, with the headings within it indented beneath,
/// and an image before each that is the name of a stat block. It has everything in the table of contents, whether
/// or not the text of the adventure has been read.
///
/// Tapping a line performs the action set by ``SwiftUICore/View/onOpenReference(perform:)-(_)->_``. It is passed the
/// same reference to the adventure that a link in text has, so an app can open both in the same way:
/// ```swift
/// AdventureContents(adventure: adventure)
///     .onOpenReference { reference in
///         if case let .adventure(id, chapter, section, index) = reference {
///             showAdventure(id: id, chapter: chapter, section: section, index: index)
///         }
///     }
/// ```
///
/// Place the view within a `ScrollView`, since a table of contents can have hundreds of lines.
///
/// ## Styling
/// Lines are displayed in the primary color. Inline markup is displayed in the style set by
/// ``SwiftUICore/View/markupStyle(_:)``.
public struct AdventureContents: View {
    /// Adventure to display the table of contents of.
    private let adventure: Adventure

    /// Creates a view of the table of contents of an adventure.
    ///
    /// - Parameter adventure: Adventure to display the table of contents of.
    public init(adventure: Adventure) {
        self.adventure = adventure
    }

    public var body: some View {
        ContentsList(adventure)
    }
}

#Preview {
    @Previewable @State var opened: MarkupReference?

    let adventure = Adventure(
        name: "Rats in the Cellar",
        id: "RitC",
        source: "RitC",
        group: .homebrew,
        published: .now,
        level: .range(1...2),
        storyline: .init(rawValue: "Vermin"),
        contents: [
            Contents("Introduction"),
            Contents("The Cellar",
                     ordinal: .chapter(1),
                     headers:
                     "Barrels",
                     .init("Treasure", depth: 1),
                     "Rats",
                     .init("Treasure", depth: 1),
                     .init("Giant Rat", depth: 1, statblock: .named(source: "MM"))),
        ],
    )

    ScrollView {
        AdventureContents(adventure: adventure)
            .padding()
    }
    .tint(.statBlock)
    .frame(width: 400, height: 400)
    .onOpenReference { opened = $0 }
    .popover(item: $opened) { reference in
        Text(verbatim: String(describing: reference))
            .padding()
    }
}

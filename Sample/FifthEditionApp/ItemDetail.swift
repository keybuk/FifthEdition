//
//  ItemDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying the stats and description of an item, with rolls that can be made.
struct ItemDetail: View {
    /// Content that the rules for the item's type and properties are looked up in.
    @Environment(Library.self) private var library

    /// Item to display.
    private let item: Item

    /// Creates a view of an item.
    /// - Parameter item: Item to display.
    init(item: Item) {
        self.item = item
    }

    var body: some View {
        VStack(alignment: .leading) {
            ItemStats(item: item)
            ItemEntries(item: item, baseItems: library.baseItems)
        }
        .statBlockStyle(edition: item.edition)
    }
}

#Preview {
    ScrollView {
        ItemDetail(item: Item(
            name: "Bag of Holding",
            source: "XDMG",
            entries: ["This bag has an interior space considerably larger than its outside dimensions."],
        ))
        .padding()
    }
    .environment(PopoverQueue())
    .environment(Library())
}

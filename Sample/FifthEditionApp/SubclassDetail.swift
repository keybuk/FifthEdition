//
//  SubclassDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/29/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying a subclass, with rolls that can be made.
struct SubclassDetail: View {
    /// Content that the features are looked up in.
    @Environment(Library.self) private var library

    /// Subclass to display.
    private let subclass: Subclass

    /// Creates a view of a subclass.
    /// - Parameter subclass: Subclass to display.
    init(subclass: Subclass) {
        self.subclass = subclass
    }

    var body: some View {
        SubclassEntries(subclass: subclass, features: library.features(of: subclass))
            .statBlockStyle(edition: subclass.edition)
    }
}

#Preview {
    ScrollView {
        SubclassDetail(subclass: Subclass(
            name: "Path of the Berserker",
            shortName: "Berserker",
            source: "XPHB",
            characterClass: "Barbarian|XPHB",
            features: ["Frenzy|Barbarian|XPHB|Berserker|XPHB|3"],
        ))
        .padding()
    }
    .environment(Library())
    .environment(PopoverQueue())
}

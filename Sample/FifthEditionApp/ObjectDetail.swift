//
//  ObjectDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying the stats and description of an object, with rolls that can be made.
struct ObjectDetail: View {
    /// Object to display.
    private let object: Object

    /// Creates a view of an object.
    /// - Parameter object: Object to display.
    init(object: Object) {
        self.object = object
    }

    var body: some View {
        VStack(alignment: .leading) {
            ObjectStats(object: object)
            ObjectEntries(object: object)
        }
        .statBlockStyle(edition: object.edition)
    }
}

#Preview {
    ScrollView {
        ObjectDetail(object: Object(
            name: "Ballista",
            source: "DMG",
            type: .siegeWeapon,
            entries: ["A ballista is a massive crossbow that fires heavy bolts."],
        ))
        .padding()
    }
    .environment(PopoverQueue())
}

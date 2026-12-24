//
//  CharacterOptionDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying the stats and description of a character option, with rolls that can be made.
struct CharacterOptionDetail: View {
    /// Character option to display.
    private let option: CharacterOption

    /// Creates a view of a character option.
    /// - Parameter option: Character option to display.
    init(option: CharacterOption) {
        self.option = option
    }

    var body: some View {
        VStack(alignment: .leading) {
            CharacterOptionStats(option: option)
            CharacterOptionEntries(option: option)
        }
        .statBlockStyle(edition: option.edition)
    }
}

#Preview {
    ScrollView {
        CharacterOptionDetail(option: CharacterOption(
            name: "Anvilwrought",
            source: "MOT",
            entries: ["You were forged by a god."],
        ))
        .padding()
    }
    .environment(PopoverQueue())
}

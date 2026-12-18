//
//  CreatureStat.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/26/26.
//

import SwiftUI

struct CreatureStat: View {
    private let bundle: Bundle?
    private let text: Text
    private let title: Text

    init(_ title: LocalizedStringKey,
         _ text: LocalizedStringKey,
         tableName: String? = nil,
         bundle: Bundle? = .module,
         comment: StaticString? = nil)
    {
        self.bundle = bundle
        self.title = Text(title, tableName: tableName, bundle: bundle, comment: comment)
            .fontWeight(.bold)
            .foregroundStyle(.tint)
        self.text = Text(text, tableName: tableName, bundle: bundle, comment: comment)
    }

    var body: some View {
        Text("\(title) \(text)", bundle: bundle)
            .hangingIndent(10)
    }
}

#Preview {
    ScrollView {
        VStack(alignment: .leading) {
            // Prevent preview text from appearing in string catalog.
            let armorClass = String("12")
            let languages = "Common, Draconic, Elvlish; understands Abyssal and Infernal but can't speak them; "
                + "telepathy 60 ft."
            CreatureStat("Armor Class", "\(armorClass)")
            CreatureStat("Languages", "\(languages)")
        }
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .padding()
}

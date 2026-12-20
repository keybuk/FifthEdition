//
//  Stat.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/26/26.
//

import SwiftUI

/// View displaying a line of a stat block, with its title in bold.
///
/// The title has the active ``tint(_:)`` color, and the lines after the first are indented.
struct Stat: View {
    /// Bundle holding the localized strings.
    private let bundle: Bundle?

    /// Text of the stat.
    private let text: Text

    /// Title of the stat, in its style.
    private let title: Text

    /// Creates a view displaying a line of a stat block.
    /// - Parameters:
    ///   - title: Title of the stat.
    ///   - text: Text of the stat.
    ///   - tableName: Name of the string table holding the localized strings, or `nil` for the default table.
    ///   - bundle: Bundle holding the localized strings.
    ///   - comment: Comment describing the strings to localizers.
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
            let languages = "Common, Draconic, Elvish; understands Abyssal and Infernal but can't speak them; "
                + "telepathy 60 ft."
            Stat("Armor Class", "\(armorClass)")
            Stat("Languages", "\(languages)")
        }
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .padding()
}

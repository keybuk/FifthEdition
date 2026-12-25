//
//  LanguageStats.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import FifthEdition
import SwiftUI

/// View displaying the speakers, origin, and script of a language.
///
/// Each has a line of its own, and those that aren't known have none.
struct LanguageStats: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Rules for the language to display.
    private let rules: Language.Rules

    /// Creates a view displaying the stats of a language.
    /// - Parameter rules: Rules for the language to display.
    init(_ rules: Language.Rules) {
        self.rules = rules
    }

    var body: some View {
        VStack(alignment: .leading) {
            if !rules.typicalSpeakers.isEmpty {
                let speakers = rules.typicalSpeakers
                    .formatted(.list(type: .and, width: .narrow).locale(locale))
                Stat("Typical Speakers:", "\(markup: speakers, style: markupStyle, locale: locale)")
            }

            if let origin = rules.origin {
                Stat("Origin:", "\(markup: origin, style: markupStyle, locale: locale)")
            }

            if let script = rules.script {
                Stat("Script:", "\(script.rawValue)")
            }
        }
        .idealHeight()
    }
}

#Preview {
    let rules = Language.Rules(
        name: "Draconic",
        source: "XPHB",
        typicalSpeakers: ["{@filter Dragons|bestiary|type=dragon}", "{@creature Kobold Warrior|XMM|kobolds}"],
        origin: "Dragons",
        script: Script("Draconic"),
    )

    ScrollView {
        LanguageStats(rules)
            .tint(.statBlock)
            .padding()
    }
}

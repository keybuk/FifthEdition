//
//  StatSection.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a section of the stats of something, such as the hull of a vehicle.
///
/// The section has a heading in the active ``tint(_:)`` color with a rule beneath it, and then its content.
struct StatSection<Content: View>: View {
    /// Content of the section.
    private let content: Content

    /// Title of the section.
    private let title: LocalizedStringKey

    /// Creates a view displaying a section.
    /// - Parameters:
    ///   - title: Title of the section.
    ///   - content: Content of the section.
    init(_ title: LocalizedStringKey, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }

    var body: some View {
        Text(title, bundle: .module)
            .font(.title3.lowercaseSmallCaps())
            .foregroundStyle(.tint)
            .padding(.top, 8)

        Divider()
            .background(.tint)

        content
    }
}

#Preview {
    // Prevent preview text from appearing in string catalog.
    let title = String("Weapons: Ballistas")
    let text = String("Armor Class 15")

    ScrollView {
        VStack(alignment: .leading) {
            StatSection("\(title)") {
                Text(verbatim: text)
            }
        }
        .tint(.statBlock)
        .padding()
    }
}

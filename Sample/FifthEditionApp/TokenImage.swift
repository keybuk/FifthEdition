//
//  TokenImage.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition
import SwiftUI

/// View displaying the token of a creature.
struct TokenImage: View {
    /// Creature whose token to display.
    private let creature: Creature

    /// Creates a view of a creature's token.
    /// - Parameter creature: Creature whose token to display.
    init(_ creature: Creature) {
        self.creature = creature
    }

    var body: some View {
        AsyncImage(url: url) { image in
            image
                .resizable()
                .scaledToFit()
        } placeholder: {
            Image(systemName: "circle.dashed")
                .resizable()
                .scaledToFit()
                .foregroundStyle(.tertiary)
        }
    }

    /// Location of the token, or `nil` when the creature doesn't have one.
    private var url: URL? {
        guard let path = creature.tokenPath else { return nil }
        return .images?.appending(path: path)
    }
}

#Preview {
    HStack {
        TokenImage(Creature(name: "Aboleth", source: "XMM", hasToken: true))
        TokenImage(Creature(name: "Aboleth", source: "XMM"))
    }
    .frame(height: 64)
    .padding()
}

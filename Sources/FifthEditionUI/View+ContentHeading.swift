//
//  View+ContentHeading.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/26/26.
//

import FifthEdition
import SwiftUI

extension View {
    /// Displays the view as the heading of a piece of content, in the format of an edition.
    ///
    /// Use this on the name of content that has one view for both editions, such as ``DeityStats``. The heading uses
    /// the active ``tint(_:)`` color.
    ///
    /// - Parameter edition: Edition whose format to use.
    /// - Returns: View with the font and color of a heading.
    func contentHeading(edition: Edition) -> some View {
        font(.title.lowercaseSmallCaps())
            .fontDesign(edition == .legacy ? .serif : nil)
            .fontWeight(edition == .legacy ? .semibold : .bold)
            .foregroundStyle(.tint)
    }
}

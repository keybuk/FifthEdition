//
//  View+IdealHeight.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/25/26.
//

import SwiftUI

extension View {
    /// Keeps the view at the height of its content.
    ///
    /// Use this on a stack that can be placed within another. The outer stack divides its height between its views, and
    /// can offer the inner one less than its content needs even when there is room for all of it, which truncates text.
    ///
    /// - Returns: View that ignores the height it is offered.
    func idealHeight() -> some View {
        fixedSize(horizontal: false, vertical: true)
    }
}

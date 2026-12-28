//
//  TextAlignment+HorizontalAlignment.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import SwiftUI

extension TextAlignment {
    /// Alignment of the views of a stack that matches that of the lines of their text.
    var horizontalAlignment: HorizontalAlignment {
        switch self {
        case .center: .center
        case .leading: .leading
        case .trailing: .trailing
        }
    }
}

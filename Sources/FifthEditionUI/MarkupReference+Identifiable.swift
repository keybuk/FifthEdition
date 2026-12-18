//
//  MarkupReference+Identifiable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/18/26.
//

import FifthEdition

extension MarkupReference: Identifiable {
    /// The reference itself, which identifies it.
    ///
    /// This lets a view present something for a reference, such as a popover for the one that was tapped.
    public var id: Self {
        self
    }
}

//
//  ExpandedStatblocks.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/28/26.
//

import SwiftUI

extension EnvironmentValues {
    /// Titles of the collapsible statblocks that have been opened, or `nil` when each keeps track of itself.
    ///
    /// A lazy stack forgets the state of a view that has scrolled off the screen, so the view of a chapter keeps the
    /// titles for each of its rows. Statblocks with the same title in one row open and close together.
    @SwiftUI.Entry var expandedStatblocks: Binding<Set<String>>?
}

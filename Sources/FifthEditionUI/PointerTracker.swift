//
//  PointerTracker.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/18/26.
//

import SwiftUI

/// Location of the pointer within a view.
///
/// The location is held outside the state of the view, so that the view is not updated each time the pointer moves.
@MainActor
final class PointerTracker {
    /// Last location of the pointer in the coordinate space of the view, or `nil` if it has not been over the view.
    var location: CGPoint?

    /// Creates a tracker with no location.
    nonisolated init() {}
}

extension View {
    /// Keeps the location of the pointer within this view in a tracker.
    ///
    /// The location is that of the pointer as it moves over the view, and of the start of each press. A touch on a
    /// touchscreen presses without first moving the pointer there, so the move alone would leave the location of
    /// an earlier press.
    /// - Parameter tracker: Tracker to keep the location in.
    /// - Returns: Modified view.
    func trackingPointer(with tracker: PointerTracker) -> some View {
        onContinuousHover(coordinateSpace: .local) { phase in
            if case let .active(location) = phase {
                tracker.location = location
            }
        }
        // The press is taken at its start, which comes before the action of a link that it taps.
        .simultaneousGesture(DragGesture(minimumDistance: 0, coordinateSpace: .local).onChanged { value in
            tracker.location = value.startLocation
        })
    }
}

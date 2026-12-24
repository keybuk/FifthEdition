//
//  PopoverQueue.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/23/26.
//

import Observation

/// Opens the popovers of a window one at a time.
///
/// On iOS, a popover given a new item while it closes shows it without the adaptation, so it opens as a sheet. Two
/// popovers opened while another closes prevent each other from being shown. So a popover opened while another is on
/// screen waits until that has closed.
@MainActor
@Observable
final class PopoverQueue {
    /// Whether a popover is on screen, which it still is while it closes.
    private var isShown = false

    /// Opens the popover that is waiting, or `nil` when none is.
    private var next: (() -> Void)?

    /// Opens the popover that was waiting for another to close, if there is one.
    func didClose() {
        isShown = false
        next?()
        next = nil
    }

    /// Makes popovers opened from now on wait for the one on screen to close.
    func didOpen() {
        isShown = true
    }

    /// Opens a popover, once any other has closed.
    /// - Parameter action: Opens the popover. Only the last one waiting is performed.
    func open(perform action: @escaping () -> Void) {
        #if os(macOS)
        // The popover stays open for a click outside it, so its content is replaced.
        action()
        #else
        if isShown {
            next = action
        } else {
            action()
        }
        #endif
    }
}

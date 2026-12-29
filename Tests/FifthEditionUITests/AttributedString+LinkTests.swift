//
//  AttributedString+LinkTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Foundation
import Testing
@testable import FifthEditionUI

struct AttributedStringLinkTests {
    /// Link given to text.
    private let link = URL(string: "fifthedition:reference")

    @Test
    func `text that is all one link has it`() {
        var text = AttributedString("Vault")
        text.link = link
        #expect(text.wholeLink == link)
    }

    @Test
    func `text with several styles in one link has it`() {
        var text = AttributedString("Vault ")
        var door = AttributedString("Door")
        door.inlinePresentationIntent = .stronglyEmphasized
        text += door
        text.link = link
        #expect(text.wholeLink == link)
    }

    @Test
    func `text that is only partly a link has none`() {
        var text = AttributedString("Vault")
        text.link = link
        #expect((text + " and beyond").wholeLink == nil)
        #expect(("The " + text).wholeLink == nil)
    }

    @Test
    func `text with different links has none`() {
        var vault = AttributedString("Vault")
        vault.link = link
        var door = AttributedString("Door")
        door.link = URL(string: "fifthedition:roll")
        #expect((vault + door).wholeLink == nil)
    }

    @Test
    func `text without a link has none`() {
        #expect(AttributedString("Vault").wholeLink == nil)
        #expect(AttributedString().wholeLink == nil)
    }
}

//
//  TextAlignment+HorizontalAlignmentTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import SwiftUI
import Testing
@testable import FifthEditionUI

struct TextAlignmentHorizontalAlignmentTests {
    @Test(arguments: zip(
        [TextAlignment.center, .leading, .trailing],
        [HorizontalAlignment.center, .leading, .trailing],
    ))
    func `Text and stack have the same alignment`(alignment: TextAlignment, expected: HorizontalAlignment) {
        #expect(alignment.horizontalAlignment == expected)
    }
}

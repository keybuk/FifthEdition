//
//  CopyDecodableContainerTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CopyDecodableContainerTests {
    /// Container that keeps the configuration it is decoded with.
    struct Container: CopyDecodableContainer {
        var configuration: String?

        init(from _: any Decoder, resolvingWith configuration: String?) throws {
            self.configuration = configuration
        }
    }

    @Test
    func `Decodes without a configuration`() throws {
        let container = try JSONDecoder().decode(Container.self, from: Data("{}".utf8))
        #expect(container.configuration == nil)
    }

    @Test
    func `Decodes with a configuration`() throws {
        let container = try JSONDecoder().decode(Container.self, from: Data("{}".utf8), configuration: "parents")
        #expect(container.configuration == "parents")
    }
}

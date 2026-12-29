//
//  EntryReference.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/29/26.
//

import FifthEdition
import SwiftUI

/// View displaying an entry that refers to a feature or feat, as a link to it.
struct EntryReference: View {
    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Name to display.
    private let name: String

    /// Reference that the link opens.
    private let reference: MarkupReference

    /// Creates a view displaying a link.
    /// - Parameters:
    ///   - name: Name to display.
    ///   - reference: Reference that the link opens.
    init(_ name: String, reference: MarkupReference) {
        self.name = name
        self.reference = reference
    }

    var body: some View {
        Text("\(markupStyle.resolve(link))", bundle: .module)
    }

    /// Name with the attribute of the reference.
    private var link: AttributedString {
        var link = AttributedString(name)
        link[AttributeScopes.FifthEditionAttributes.ReferenceAttribute.self] = reference
        return link
    }
}

#Preview {
    @Previewable @State var opened: MarkupReference?

    EntryReference("Archery", reference: .content(.feat, name: "Archery", source: "XPHB"))
        .tint(.statBlock)
        .padding()
        .onOpenReference { opened = $0 }
        .popover(item: $opened) { reference in
            Text(verbatim: String(describing: reference))
                .padding()
        }
}

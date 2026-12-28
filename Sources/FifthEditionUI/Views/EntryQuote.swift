//
//  EntryQuote.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import FifthEdition
import SwiftUI

/// View displaying a quote, and who or what it is from.
///
/// Quotation marks surround the whole of the quote rather than each of its paragraphs, and its text is in italics,
/// unless the quote is to be displayed without either. The people quoted follow it, then the work it is taken from.
///
/// A quote with the style `Entry.Quote.Style.pull` is centered, and in larger type. Any other is centered only where
/// the text around it is.
struct EntryQuote: View {
    /// Font of the text around the quote, or `nil` for the default.
    @Environment(\.font) private var font

    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Alignment of the text around the quote.
    @Environment(\.multilineTextAlignment) private var multilineTextAlignment

    /// Quote to display.
    private let quote: Entry.Quote

    /// Creates a view displaying a quote.
    /// - Parameter quote: Quote to display.
    init(_ quote: Entry.Quote) {
        self.quote = quote
    }

    var body: some View {
        let isPull = quote.style == .pull
        let isCentered = isPull || multilineTextAlignment == .center

        VStack(alignment: isCentered ? .center : .leading, spacing: 8) {
            ForEach(quote.entries.indices, id: \.self) { index in
                paragraph(at: index)
            }
            .italic(quote.skipItalics != true)
            .font(isPull ? .title3 : font)

            if let attribution {
                attribution
                    .multilineTextAlignment(isPull ? .center : .trailing)
                    .frame(maxWidth: .infinity, alignment: isPull ? .center : .trailing)
            }
        }
        .multilineTextAlignment(isCentered ? .center : .leading)
        .frame(maxWidth: .infinity, alignment: isCentered ? .center : .leading)
    }

    /// Returns the view for a paragraph of the quote, with the quotation marks that it has.
    ///
    /// An entry that isn't text, such as a list, is displayed without quotation marks.
    /// - Parameter index: Index of the entry.
    @ViewBuilder
    private func paragraph(at index: Int) -> some View {
        let entry = quote.entries[index]
        if entry.isText {
            let text = Text("\(entry: entry, style: markupStyle, locale: locale)", bundle: .module)
            let hasMarks = quote.skipMarks != true

            switch (hasMarks && index == quote.entries.startIndex, hasMarks && index == quote.entries.endIndex - 1) {
            case (true, true): Text("“\(text)”", bundle: .module)
            case (true, false): Text("“\(text)", bundle: .module)
            case (false, true): Text("\(text)”", bundle: .module)
            case (false, false): text
            }
        } else {
            EntryView(entry)
        }
    }

    /// People quoted, one to a line, and the work the quote is taken from, or `nil` when it has neither.
    private var attribution: Text? {
        let people = quote.by.map { Text(markup: $0, style: markupStyle, locale: locale) }
        let by = people.dropFirst().reduce(people.first) { by, person in
            if let by { Text("\(by)\n\(person)", bundle: .module) } else { person }
        }
        let from = if let from = quote.from {
            Text(markup: from, style: markupStyle, locale: locale).italic()
        } else {
            nil as Text?
        }

        return switch (by, from) {
        case let (by?, from?): Text("— \(by), \(from)", bundle: .module)
        case let (by?, nil): Text("— \(by)", bundle: .module)
        case let (nil, from?): Text("— \(from)", bundle: .module)
        case (nil, nil): nil
        }
    }
}

#Preview("Quote") {
    ScrollView {
        VStack(alignment: .leading, spacing: 16) {
            EntryQuote(.init(
                entries: ["Never trust a mimic, even when it says it is a {@item chest|XPHB}."],
                by: ["Volothamp Geddarm"],
                from: "Volo's Guide to Monsters",
            ))

            EntryQuote(.init(
                entries: [
                    "A quote of more than one paragraph has a quotation mark before the first.",
                    "It has another after the last.",
                ],
                by: ["Elminster", "The Sage of Shadowdale"],
            ))

            EntryQuote(.init(entries: ["No one has claimed to have said this."]))
        }
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .padding()
}

#Preview("Pull Quote") {
    ScrollView {
        EntryQuote(.init(
            entries: ["The dungeon is only as dangerous as those who enter it."],
            from: "Dungeon Master's Guide",
            style: .pull,
        ))
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .padding()
}

#Preview("Without Marks or Italics") {
    ScrollView {
        EntryQuote(.init(
            entries: ["The author has made other arrangements.", .list(.init(items: ["Such as a list."]))],
            by: ["The Author"],
            skipMarks: true,
            skipItalics: true,
        ))
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .padding()
}

//
//  EntryTable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import FifthEdition
import SwiftUI

/// View displaying a table of entries.
///
/// The table fills the width it has and wraps the text of its cells. It scrolls sideways only when a column of text
/// would otherwise be narrower than a few words. Alternate rows are striped with the active ``tint(_:)`` color, unless
/// the table has no stripes.
///
/// Entries within the cells are displayed at ``EntryDepth/inline``. A cell that is all one link can be tapped anywhere
/// within it.
struct EntryTable: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Width of a few words, which a column of text is never narrower than.
    @ScaledMetric private var proseWidth: CGFloat = 120

    /// Table to display.
    private let table: Entry.Table

    /// Creates a view displaying a table of entries.
    /// - Parameter table: Table to display.
    init(_ table: Entry.Table) {
        self.table = table
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            if !table.intro.isEmpty {
                EntryView(table.intro)
            }

            if let caption = table.caption {
                Text("\(caption)", bundle: .module)
                    .bold()
            }

            ViewThatFits(in: .horizontal) {
                grid

                ScrollView(.horizontal) {
                    grid
                        // The scroll view is as tall as the table, so it can't also limit the height of a picture.
                        .environment(\.limitsImageHeight, false)
                }
                // Nothing else says that there are more columns, when the last to fit ends at the edge.
                .scrollIndicatorsFlash(onAppear: true)
            }

            if !table.footnotes.isEmpty {
                EntryView(table.footnotes)
                    .font(.footnote)
            }

            if !table.outro.isEmpty {
                EntryView(table.outro)
            }
        }
    }

    /// Labels of the columns, and cells of the rows beneath them.
    private var grid: some View {
        EntryTableLayout(columnStyles: table.colStyles, proseWidth: proseWidth) {
            let labelRows = labelRows
            ForEach(labelRows.indices, id: \.self) { row in
                ForEach(labelRows[row]) { label in
                    view(for: label.content, column: label.column)
                        .entryTableCell(row: row, column: label.column, span: label.span)
                }
            }

            let rows = rows
            ForEach(rows.indices, id: \.self) { index in
                let row = labelRows.count + index
                if table.isStriped != false, index.isMultiple(of: 2) {
                    Rectangle()
                        .fill(.tint.opacity(0.1))
                        .entryTableRow(row)
                }

                ForEach(rows[index]) { cell in
                    view(for: cell.content, column: cell.column, isIndented: cell.isIndented)
                        .entryTableCell(row: row, column: cell.column, span: cell.span)
                }
            }
        }
        .entryDepth(.inline)
    }

    /// Rows of labels, positioned in the columns that they span.
    private var labelRows: [[Cell<Entry.Table.Label>]] {
        let labelRows = if table.colLabelRows.isEmpty { [table.colLabels] } else { table.colLabelRows }
        return labelRows.filter { !$0.isEmpty }.map { labels in
            cells(for: labels) { label in
                if case let .header(header) = label { header.width } else { nil }
            }
        }
    }

    /// Rows of cells, positioned in the columns that they span.
    private var rows: [[Cell<Entry>]] {
        table.rows.map { row in
            let (entries, style): ([Entry], Entry.Table.Row.Style?) = switch row {
            case let .cells(entries): (entries, nil)
            case let .row(row): (row.row, row.style)
            }

            var cells = cells(for: entries) { entry in
                if case let .tableCell(cell) = entry { cell.width } else { nil }
            }
            if style == .indentFirst, !cells.isEmpty {
                cells[0].isIndented = true
            }
            return cells
        }
    }

    /// Returns cells positioned in the columns that they span.
    /// - Parameters:
    ///   - contents: Contents of the cells of a row.
    ///   - span: Closure returning the number of columns spanned by a cell, or `nil` when it has no width of its own.
    /// - Returns: Cell for each of the contents.
    private func cells<Content>(for contents: [Content], span: (Content) -> Int?) -> [Cell<Content>] {
        contents.reduce(into: []) { cells, content in
            let column = if let last = cells.last { last.column + last.span } else { 0 }
            cells.append(Cell(content: content, column: column, span: max(span(content) ?? 1, 1)))
        }
    }

    /// Returns the view for a label.
    /// - Parameters:
    ///   - label: Label to display.
    ///   - column: Index of the first column of the label.
    private func view(for label: Entry.Table.Label, column: Int) -> some View {
        let (markup, style) = switch label {
        case let .string(markup): (markup, nil as Entry.Table.ColumnStyle?)
        case let .header(header): (header.entry, header.style)
        }

        return Text(markup: markup, style: markupStyle, locale: locale)
            .bold()
            .modifier(CellModifier(textAlignment: style?.textAlignment ?? textAlignment(of: column)))
            .frame(maxHeight: .infinity, alignment: .bottom)
    }

    /// Returns the view for a cell.
    /// - Parameters:
    ///   - entry: Entry to display, which may be a cell with a roll.
    ///   - column: Index of the first column of the cell.
    ///   - isIndented: Whether the cell is indented.
    private func view(for entry: Entry, column: Int, isIndented: Bool) -> some View {
        Group {
            switch entry {
            case let .tableCell(cell):
                if let entry = cell.entry {
                    EntryView(entry)
                } else if let roll = cell.roll {
                    Text("\(roll, style: markupStyle, locale: locale)", bundle: .module)
                }
            default:
                EntryView(entry)
            }
        }
        .padding(.leading, isIndented ? 16 : 0)
        .modifier(CellModifier(textAlignment: textAlignment(of: column)))
        .modifier(CellLinkModifier(link: link(of: entry)))
    }

    /// Returns the link of a cell whose text is all one link.
    /// - Parameter entry: Entry displayed in the cell, which may be a cell with a roll.
    /// - Returns: `nil` if any of the cell isn't part of the link.
    private func link(of entry: Entry) -> URL? {
        let entry = if case let .tableCell(cell) = entry { cell.entry } else { entry as Entry? }
        guard let entry, entry.isText, let text = AttributedString(entry: entry, locale: locale) else { return nil }
        return markupStyle.resolve(text).wholeLink
    }

    /// Returns the alignment of text in a column.
    /// - Parameter column: Index of the column.
    private func textAlignment(of column: Int) -> Entry.Table.ColumnStyle.TextAlignment {
        guard table.colStyles.indices.contains(column) else { return .leading }
        return table.colStyles[column].textAlignment ?? .leading
    }
}

private extension EntryTable {
    /// Cell of a table, positioned in the columns that it spans.
    struct Cell<Content>: Identifiable {
        /// Label or entry displayed in the cell.
        let content: Content

        /// Index of the first column.
        let column: Int

        /// Whether the cell is indented.
        var isIndented = false

        /// Number of columns.
        let span: Int

        /// First column, since no other cell of the row begins there.
        var id: Int {
            column
        }
    }
}

private extension EntryTable {
    /// Modifies a cell to open a link when tapped anywhere within it.
    ///
    /// Links in text as narrow as a number don't respond to taps, as of iOS 27, when the text can be selected.
    struct CellLinkModifier: ViewModifier {
        /// Action that opens the URLs of links.
        @Environment(\.openURL) private var openURL

        /// Link to open, or `nil` when the cell has none.
        let link: URL?

        func body(content: Content) -> some View {
            if let link {
                content
                    .frame(maxHeight: .infinity, alignment: .top)
                    .overlay {
                        Button {
                            openURL(link)
                        } label: {
                            Color.clear.contentShape(.rect)
                        }
                        .buttonStyle(.plain)
                        // The text is already a link.
                        .accessibilityHidden(true)
                    }
            } else {
                content
            }
        }
    }
}

private extension EntryTable {
    /// Modifies the content of a cell to fill it, with space around its edges.
    struct CellModifier: ViewModifier {
        /// Alignment of text in the cell.
        let textAlignment: Entry.Table.ColumnStyle.TextAlignment

        func body(content: Content) -> some View {
            let (alignment, multilineTextAlignment): (SwiftUI.Alignment, SwiftUI.TextAlignment) = switch textAlignment {
            case .center: (.center, .center)
            case .leading: (.leading, .leading)
            case .trailing: (.trailing, .trailing)
            }

            content
                .multilineTextAlignment(multilineTextAlignment)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .frame(maxWidth: .infinity, alignment: alignment)
        }
    }
}

#Preview("Rolls") {
    ScrollView {
        EntryTable(.init(
            caption: "Trinkets",
            colLabels: [.string("{@dice d100}"), .string("Trinket")],
            colStyles: ["col-2 text-center", "col-10"],
            rows: [
                .cells([.tableCell(.init(roll: .exact(1, pad: true))), "A mummified goblin hand"]),
                .cells([
                    .tableCell(.init(roll: .range(min: 2, max: 50, pad: true))),
                    .string("A piece of crystal that faintly glows in the moonlight, wrapped in a scrap of cloth from "
                        + "the robe of a {@creature lich|XMM}"),
                ]),
                .cells([.tableCell(.init(roll: .range(min: 51, max: 0, pad: true))), "Nothing"]),
            ],
            footnotes: ["Footnotes are displayed beneath the table."],
        ))
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .padding()
}

#Preview("Label Rows") {
    ScrollView {
        EntryTable(.init(
            colLabelRows: [
                [.string(""), .header(.init(entry: "Damage", width: 2, style: "text-center"))],
                [.string("Weapon"), .string("One Hand"), .string("Two Hands")],
            ],
            colStyles: ["col-6", "col-3 text-center", "col-3 text-right"],
            rows: [
                .cells([.tableCell(.init(entry: "{@i Martial Weapons}", width: 3))]),
                .row(.init(style: .indentFirst, row: ["Battleaxe", "{@damage 1d8}", "{@damage 1d10}"])),
                .row(.init(style: .indentFirst, row: ["Longsword", "{@damage 1d8}", "{@damage 1d10}"])),
            ],
        ))
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .padding()
}

#Preview("Links") {
    @Previewable @State var opened: MarkupReference?

    ScrollView {
        EntryTable(.init(
            caption: "Levels of the Cellar",
            colLabels: [.string("Level"), .string("Name"), .string("Guardian")],
            colStyles: ["col-2 text-center", "col-5", "col-5"],
            rows: [
                .cells(["{@area 1|02c|x}", "Cheese Store", "{@creature Giant Rat|XMM}"]),
                .cells(["{@area 2|0dc|x}", "Wine Racks", "A {@creature mimic|XMM}, which looks like a wine rack"]),
            ],
        ))
        .onOpenReference { opened = $0 }
        .popover(item: $opened) { reference in
            Text(verbatim: "\(reference)")
                .padding()
        }
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .padding()
}

#Preview("Bonuses and Dice") {
    @Previewable @State var tapped: MarkupRoll?

    ScrollView {
        EntryTable(.init(
            caption: "Rat Catcher Features",
            colLabels: [.string("Level"), .string("Rat Damage"), .string("Trap Die"), .string("Scurrying Speed")],
            colStyles: ["col-3 text-center", "col-3 text-center", "col-3 text-center", "col-3 text-center"],
            rows: [
                .cells([
                    1,
                    .bonus(.init(value: 1)),
                    .dice(.init(toRoll: .dice(.d6), rollable: true)),
                    .bonusSpeed(.init(value: 0)),
                ]),
                .cells([
                    2,
                    .bonus(.init(value: 2)),
                    .dice(.init(toRoll: 2 * .d6, rollable: true)),
                    .bonusSpeed(.init(value: 10)),
                ]),
            ],
        ))
        .onRoll { tapped = $0 }
        .popover(item: $tapped) { roll in
            if case let .dice(.dice(dice), _) = roll {
                DiceView(dice)
                    .frame(minWidth: 200)
                    .padding()
            }
        }
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .padding()
}

#Preview("Scrolling") {
    ScrollView {
        EntryTable(.init(
            colLabels: ["Region", "Climate", "Rulers", "Allies", "Enemies"].map { .string($0) },
            colStyles: ["col-2", "col-2", "col-2", "col-3", "col-3"],
            rows: [
                .cells([
                    "The northern reaches of the frozen coast",
                    "Cold for most of the year, and colder for the rest",
                    "A council of elders who seldom agree",
                    "Traders from the islands across the sea",
                    "Everyone who has tried to tax them",
                ]),
                .cells([
                    "The southern marshes",
                    "Damp in every season, without exception",
                    "Whoever arrived most recently",
                    "None that will admit to it in public",
                    "The mosquitoes, principally",
                ]),
            ],
        ))
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .frame(width: 400)
    .padding()
}

#Preview("Without Stripes") {
    ScrollView {
        EntryTable(.init(
            isStriped: false,
            colLabels: [.string("Level"), .string("Bonus")],
            rows: [
                .cells([1, "+2"]),
                .cells([5, .list(.init(items: ["+3", "Entries of any type can be in a cell."]))]),
            ],
        ))
    }
    .textSelection(.enabled)
    .tint(.legacyStatBlock)
    .padding()
}

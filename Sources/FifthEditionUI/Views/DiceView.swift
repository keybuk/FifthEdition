//
//  DiceView.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/18/26.
//

import FifthEdition
import SwiftUI

/// View displaying a roll of dice, which can be changed or rolled again.
///
/// The view shows the value of the roll, which begins as the average of the dice unless another value is given,
/// above a slider covering the range of possible rolls, which snaps to each of them. Moving the slider changes the
/// value, as does the button beside the value, which rolls the dice.
///
/// ```swift
/// DiceView(.dice(.d6, count: 2) + 3)
/// ```
///
/// The value is usually just read from the view. To use it elsewhere, give an action to perform when the dice are
/// rolled or the slider changes the value:
///
/// ```swift
/// DiceView(.dice(.d6, count: 2) + 3) { value in
///     damage = value
/// }
/// ```
///
/// Give the value to begin with when it is already known, such as the hit points of a creature that differ from the
/// average of their dice:
///
/// ```swift
/// DiceView(.dice(.d8, count: 2) + 2, value: 15) { value in
///     hitPoints = value
/// }
/// ```
///
/// A variable in the dice that has not been resolved rolls as its default value, or zero.
public struct DiceView: View {
    /// Action to perform when the value changes, which is passed the value.
    private let action: (@MainActor (Int) -> Void)?

    /// ``Dice`` formula to roll.
    private let dice: Dice

    /// Value that the view began with, or `nil` if it began with the average of the dice.
    private let initialValue: Int?

    /// Value currently displayed.
    @State private var value: Int

    /// Creates a view displaying a roll of dice.
    /// - Parameters:
    ///   - dice: Dice notation to roll.
    ///   - value: Value that the view begins with, or `nil` to begin with the average of the dice.
    ///   - action: Action to perform when the dice are rolled or the slider changes the value, which is passed
    ///     the value. It is not performed for the value that the view begins with.
    public init(_ dice: Dice, value: Int? = nil, onChange action: (@MainActor (Int) -> Void)? = nil) {
        self.action = action
        self.dice = dice
        initialValue = value
        _value = State(initialValue: value ?? dice.average)
    }

    public var body: some View {
        VStack {
            HStack {
                Text(value, format: .number)
                    .font(.title)
                    .monospacedDigit()
                    .contentTransition(.numericText(value: Double(value)))

                Button {
                    // The action is performed for every roll, even one that gives the same value again.
                    let roll = dice.roll()
                    withAnimation { value = roll }
                    action?(roll)
                } label: {
                    Label {
                        rollText
                    } icon: {
                        Image(systemName: "dice")
                    }
                }
                .labelStyle(.iconOnly)
            }

            // A slider can't cover a range of a single value, which fixed dice have.
            if dice.range.lowerBound < dice.range.upperBound {
                // The step makes the slider snap to each possible roll, and draw a tick for it.
                Slider(value: sliderValue, in: bounds, step: 1) { rollText }
                    .labelsHidden()
            }
        }
        .onChange(of: dice) {
            value = initialValue ?? dice.average
        }
    }

    /// Range of the slider, which is the range of possible rolls.
    private var bounds: ClosedRange<Double> {
        Double(dice.range.lowerBound)...Double(dice.range.upperBound)
    }

    /// Text describing the roll, used as the label of the button and slider.
    private var rollText: Text {
        Text("Roll", bundle: .module, comment: "Label of the button that rolls dice, and of the slider of the roll.")
    }

    /// Binding of the value of the roll to that of the slider.
    private var sliderValue: Binding<Double> {
        Binding {
            Double(value)
        } set: {
            // Moving the slider only changes the value when it reaches the next whole number.
            let newValue = Int($0.rounded())
            if newValue != value {
                value = newValue
                action?(newValue)
            }
        }
    }
}

#Preview {
    DiceView(.dice(.d6, count: 2) + 3)
        .padding()
}

#Preview("Fixed") {
    DiceView(.fixed(5))
        .padding()
}

#Preview("Action") {
    @Previewable @State var damage: Int?

    VStack {
        DiceView(.dice(.d6, count: 2) + 3) { damage = $0 }

        if let damage {
            Text(verbatim: "\(damage) Fire damage")
        }
    }
    .padding()
}

#Preview("Hit Points") {
    @Previewable @State var tapped: MarkupRoll?

    let hitPoints = HitPoints.hp(.dice(.d8, count: 2) + 2, given: 15)

    Text("\(hitPoints, style: .default)")
        .padding()
        .onRoll { tapped = $0 }
        .popover(item: $tapped) { roll in
            if case let .hitPoints(dice, given) = roll {
                DiceView(dice, value: given)
                    .frame(minWidth: 200)
                    .padding()
            }
        }
}

#Preview("Markup") {
    @Previewable @State var tapped: MarkupRoll?

    Text(markup: "The target takes {@dice 2d6 + 3} Fire damage, or {@dice 8d6} on a critical hit.", style: .default)
        .padding()
        .onRoll { tapped = $0 }
        .popover(item: $tapped) { roll in
            if case let .dice(.dice(dice), _) = roll {
                DiceView(dice)
                    .frame(minWidth: 200)
                    .padding()
            }
        }
}

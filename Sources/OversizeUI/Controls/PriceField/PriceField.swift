//
// Copyright © 2023 Alexander Romanov
// PriceField.swift, created on 15.03.2023
//

import Foundation
import SwiftUI
#if canImport(UIKit)
import UIKit
#endif

@available(macOS 14, iOS 16, tvOS 16, watchOS 9, *)
public struct PriceField: View {
    @Environment(\.fieldLabelPosition) private var labelPosition: FieldLabelPosition
    @Environment(\.platform) private var platform: Platform
    @Binding private var amount: Decimal?
    private let label: String?
    private let message: FieldMessage?
    private let currency: Locale.Currency
    private let hidesZero: Bool
    private let symbolSpacing: CGFloat = 8
    private let input = Input(decimalSeparator: Locale.current.decimalSeparator ?? ".")

    @State private var value: String = ""
    @State private var symbolWidth: CGFloat = .zero
    @FocusState private var isFocused: Bool

    public init(
        _ label: String? = nil,
        amount: Binding<Decimal>,
        currency: Locale.Currency,
        message: FieldMessage? = nil
    ) {
        self.init(
            label: label,
            amount: Binding<Decimal?>(
                get: { amount.wrappedValue == 0 ? nil : amount.wrappedValue },
                set: { amount.wrappedValue = $0 ?? 0 }
            ),
            currency: currency,
            message: message,
            hidesZero: true
        )
    }

    public init(
        _ label: String? = nil,
        amount: Binding<Decimal?>,
        currency: Locale.Currency,
        message: FieldMessage? = nil
    ) {
        self.init(label: label, amount: amount, currency: currency, message: message, hidesZero: false)
    }

    private init(
        label: String?,
        amount: Binding<Decimal?>,
        currency: Locale.Currency,
        message: FieldMessage?,
        hidesZero: Bool
    ) {
        self.label = label
        self.message = message
        _amount = amount
        self.currency = currency
        self.hidesZero = hidesZero

        displaySymbol = Self.symbol(for: currency, locale: .current)
    }

    public var body: some View {
        FieldContainer(labelPosition == .adjacent ? label : nil, message: message) {
            ZStack {
                TextField(placeholder, text: $value)
                    .textFieldStyle(LabeledTextFieldStyle(
                        placeholder: floatingLabel ?? "",
                        text: .constant("0"),
                        trailingInset: symbolWidth + symbolSpacing
                    ))
                    .fieldLabelPosition(floatingLabel == nil ? .default : .overInput)
                    .focused($isFocused)
                    .accessibilityLabel(label ?? placeholder)
                    #if os(iOS)
                    .keyboardType(.decimalPad)
                    #endif

                HStack(spacing: symbolSpacing) {
                    Text(value.isEmpty ? placeholder : value)
                        .lineLimit(1)
                        .headline(.medium)
                        .opacity(0)
                        .padding(.leading, .xSmall)

                    Text(displaySymbol)
                        .foregroundStyle(value.isEmpty ? Color.onSurfaceTertiary : Color.onSurfacePrimary)
                        .fixedSize()
                        .onGeometryChange(for: CGFloat.self) { geometry in
                            geometry.size.width
                        } action: { width in
                            symbolWidth = width
                        }

                    Spacer()
                }
                .offset(y: symbolOffset)
                .allowsHitTesting(false)
                .accessibilityHidden(true)
            }
            .contentShape(.rect)
            .onTapGesture {
                isFocused = true
            }
        }
        .onAppear(perform: showAmount)
        .onChange(of: value) { _, newValue in
            apply(text: newValue)
        }
        .onChange(of: amount) {
            showAmount()
        }
    }

    static func symbol(for currency: Locale.Currency, locale: Locale) -> String {
        if currency == locale.currency, let symbol = locale.currencySymbol {
            return symbol
        }
        return (locale as NSLocale).displayName(forKey: .currencySymbol, value: currency.identifier) ?? currency.identifier
    }

    private var placeholder: String {
        labelPosition == .default ? label ?? "0" : "0"
    }

    private var floatingLabel: String? {
        labelPosition == .overInput ? label : nil
    }

    private var symbolOffset: CGFloat {
        guard floatingLabel != nil else { return .zero }
        return platform == .macOS ? 7 : 10
    }

    private func showAmount() {
        let shown = input.amount(from: value)
        guard (hidesZero && shown == 0 ? nil : shown) != amount else { return }
        value = input.text(from: amount)
    }

    private func apply(text: String) {
        let formatted = input.text(from: text)
        if formatted != text {
            value = formatted
        }

        let parsed = input.amount(from: formatted, replacing: amount)
        if parsed != amount {
            amount = parsed
        }
    }

    let displaySymbol: String
}

// MARK: - Input

@available(macOS 14, iOS 16, tvOS 16, watchOS 9, *)
extension PriceField {
    struct Input {
        let decimalSeparator: String

        private let groupingSeparator = " "
        private let fractionLength = 2
        private let separators: Set<Character> = [".", ",", "٫"]

        func text(from input: String) -> String {
            let first = input.first { !$0.isWhitespace }
            let sign = first == "-" || first == "−" ? "-" : ""
            return sign + unsignedText(from: input)
        }

        private func unsignedText(from input: String) -> String {
            let characters = input.filter { $0.wholeNumberValue != nil || separators.contains($0) }
            let parts = characters.split(omittingEmptySubsequences: false) { separators.contains($0) }.map(digits)

            guard let separatorIndex = decimalSeparatorIndex(in: characters, parts: parts) else {
                return grouped(parts.joined())
            }

            let integer = parts[..<separatorIndex].joined()
            let fraction = parts[separatorIndex...].joined().prefix(fractionLength)
            return (integer.isEmpty ? "0" : grouped(integer)) + decimalSeparator + fraction
        }

        func text(from amount: Decimal?) -> String {
            guard var source = amount else { return "" }
            var rounded = Decimal()
            NSDecimalRound(&rounded, &source, fractionLength, .plain)
            return text(from: NSDecimalNumber(decimal: rounded).stringValue)
        }

        func amount(from text: String) -> Decimal? {
            let normalized = text
                .replacingOccurrences(of: groupingSeparator, with: "")
                .replacingOccurrences(of: decimalSeparator, with: ".")
            return Decimal(string: normalized, locale: Locale(identifier: "en_US_POSIX"))
        }

        func amount(from text: String, replacing current: Decimal?) -> Decimal? {
            text == self.text(from: current) ? current : amount(from: text)
        }

        private func digits(_ part: Substring) -> String {
            part.compactMap(\.wholeNumberValue).map(String.init).joined()
        }

        private func decimalSeparatorIndex(in characters: String, parts: [String]) -> Int? {
            let found = characters.filter { separators.contains($0) }
            guard !found.isEmpty else { return nil }
            if Set(found).count > 1 {
                return isGrouped(parts.dropLast()) ? parts.count - 1 : 1
            }
            let isGrouping = found.count > 1 || String(found) != decimalSeparator
            return isGrouping && isGrouped(parts[...]) ? nil : 1
        }

        private func isGrouped(_ parts: ArraySlice<String>) -> Bool {
            guard let first = parts.first, let last = parts.last, parts.count > 1 else { return false }
            return !first.isEmpty && first != "0" && last.count == 3
                && parts.dropFirst().allSatisfy { (2 ... 3).contains($0.count) }
        }

        private func grouped(_ integer: String) -> String {
            let significant = Array(integer.drop { $0 == "0" })
            if significant.isEmpty { return integer.isEmpty ? "" : "0" }

            let head = (significant.count - 1) % 3 + 1
            let tail = stride(from: head, to: significant.count, by: 3).map { String(significant[$0 ..< $0 + 3]) }
            return ([String(significant[..<head])] + tail).joined(separator: groupingSeparator)
        }
    }
}

// MARK: - Previews

@available(macOS 14, iOS 16, tvOS 16, watchOS 9, *)
private struct PriceFieldPreview: View {
    @State private var amount: Decimal = 0

    var body: some View {
        VStack {
            PriceField(amount: $amount, currency: .init("USD"))

            PriceField("Price", amount: $amount, currency: .init("USD"))

            PriceField("Monthly subscription price including taxes", amount: $amount, currency: .init("USD"))

            PriceField("Price", amount: .constant(123_456_789_012_345_678), currency: .init("USD"))
                .frame(width: 200)

            PriceField("Price", amount: $amount, currency: .init("USD"))
                .fieldLabelPosition(.overInput)
        }
        .padding()
    }
}

@available(macOS 14, iOS 16, tvOS 16, watchOS 9, *)
#Preview {
    PriceFieldPreview()
}

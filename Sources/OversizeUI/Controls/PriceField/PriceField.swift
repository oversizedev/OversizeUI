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
    @Binding private var amount: Decimal?
    private let currency: Locale.Currency
    private let hidesZero: Bool
    private let input = PriceInput(decimalSeparator: Locale.current.decimalSeparator ?? ".")

    @State private var value: String = ""

    public init(amount: Binding<Decimal>, currency: Locale.Currency) {
        self.init(
            amount: Binding<Decimal?>(
                get: { amount.wrappedValue == 0 ? nil : amount.wrappedValue },
                set: { amount.wrappedValue = $0 ?? 0 }
            ),
            currency: currency,
            hidesZero: true
        )
    }

    public init(amount: Binding<Decimal?>, currency: Locale.Currency) {
        self.init(amount: amount, currency: currency, hidesZero: false)
    }

    private init(amount: Binding<Decimal?>, currency: Locale.Currency, hidesZero: Bool) {
        _amount = amount
        self.currency = currency
        self.hidesZero = hidesZero

        let allLocalCurrencies = Locale.availableIdentifiers.compactMap { Locale(identifier: $0) }
        dispalySymbol = allLocalCurrencies.first { $0.currency == currency }?.currencySymbol ?? currency.identifier
    }

    public var body: some View {
        ZStack {
            TextField("0", text: $value)
                .textFieldStyle(.default)
            #if os(iOS)
                .keyboardType(.decimalPad)
            #endif

            HStack(spacing: 8) {
                Text(value.isEmpty ? "0" : value)
                    .lineLimit(1)
                    .headline(.medium)
                    .opacity(0)
                    .padding(.leading, .xSmall)

                Text(dispalySymbol)

                Spacer()
            }
            .allowsHitTesting(false)
        }
        .onAppear(perform: showAmount)
        .onChange(of: value) { apply(text: $0) }
        .onChange(of: amount) { _ in showAmount() }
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

    let dispalySymbol: String
}

// MARK: - Previews

@available(macOS 14, iOS 16, tvOS 16, watchOS 9, *)
private struct PriceFieldPreview: View {
    @State private var amount: Decimal = 0

    var body: some View {
        PriceField(amount: $amount, currency: .init("USD"))
            .padding()
    }
}

@available(macOS 14, iOS 16, tvOS 16, watchOS 9, *)
#Preview {
    PriceFieldPreview()
}

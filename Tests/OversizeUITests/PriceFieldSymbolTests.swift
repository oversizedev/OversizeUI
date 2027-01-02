//
// Copyright © 2027 Alexander Romanov
// PriceFieldSymbolTests.swift, created on 02.01.2027
//

import Foundation
@testable import OversizeUI
import Testing

@MainActor
struct PriceFieldSymbolTests {
    @Test(arguments: [
        ("en_US", "USD", "$"),
        ("de_DE", "EUR", "€"),
        ("en_US", "EUR", "€"),
        ("en_CA", "USD", "US$"),
    ])
    func followsTheLocale(identifier: String, currency: String, expected: String) {
        let symbol = PriceField.symbol(for: Locale.Currency(currency), locale: Locale(identifier: identifier))

        #expect(symbol == expected)
    }
}

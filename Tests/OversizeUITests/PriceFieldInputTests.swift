//
// Copyright © 2026 Alexander Romanov
// PriceFieldInputTests.swift, created on 22.12.2026
//

import Foundation
@testable import OversizeUI
import Testing

struct PriceFieldInputTests {
    @available(macOS 14, iOS 16, tvOS 16, watchOS 9, *)
    private var input: PriceField.Input {
        .init(decimalSeparator: ".")
    }

    @available(macOS 14, iOS 16, tvOS 16, watchOS 9, *)
    @Test(arguments: [
        ("", ""),
        ("0", "0"),
        ("05", "5"),
        ("1234567", "1 234 567"),
        ("12.", "12."),
        ("12,5", "12.5"),
        ("12.567", "12.56"),
        (".5", "0.5"),
        ("1.5.", "1.5"),
        ("1,234.56", "1 234.56"),
        ("1.234.567", "1 234 567"),
        ("abc", ""),
        ("1,234", "1 234"),
        ("0,125", "0.12"),
        ("-125.50", "-125.50"),
        (" -125.50", "-125.50"),
        ("−125", "-125"),
        ("12.5,", "12.5"),
        ("1.234,56", "1 234.56"),
        ("12,34,567.89", "1 234 567.89"),
        ("12,34,567", "1 234 567"),
    ])
    func formatsTypedText(typed: String, expected: String) {
        #expect(input.text(from: typed) == expected)
    }

    @available(macOS 14, iOS 16, tvOS 16, watchOS 9, *)
    @Test
    func keepsTypedAmount() {
        var text = ""
        for character in "1234.50" {
            text = input.text(from: text + String(character))
        }

        #expect(text == "1 234.50")
        #expect(input.amount(from: text) == Decimal(string: "1234.5"))
    }

    @available(macOS 14, iOS 16, tvOS 16, watchOS 9, *)
    @Test
    func keepsEveryDigitOfLongAmount() {
        let text = input.text(from: String(repeating: "9", count: 100_000))
        let amount = Decimal(string: "1" + String(repeating: "0", count: 30))

        #expect(text.filter(\.isNumber).count == 100_000)
        #expect(input.amount(from: input.text(from: amount)) == amount)
    }

    @available(macOS 14, iOS 16, tvOS 16, watchOS 9, *)
    @Test
    func keepsAmountThatIsOnlyDisplayed() {
        let amount = Decimal(string: "-1234.567")
        let text = input.text(from: amount)

        #expect(text == "-1 234.57")
        #expect(input.amount(from: text, replacing: amount) == amount)
        #expect(input.amount(from: "-1 234.5", replacing: amount) == Decimal(string: "-1234.5"))
    }

    @available(macOS 14, iOS 16, tvOS 16, watchOS 9, *)
    @Test
    func showsAmountWithLocaleSeparator() {
        let input = PriceField.Input(decimalSeparator: ",")

        #expect(input.text(from: Decimal(string: "1234.567")) == "1 234,57")
        #expect(input.amount(from: "1 234,57") == Decimal(string: "1234.57"))
        #expect(input.text(from: nil as Decimal?).isEmpty)
        #expect(input.amount(from: "") == nil)
    }
}

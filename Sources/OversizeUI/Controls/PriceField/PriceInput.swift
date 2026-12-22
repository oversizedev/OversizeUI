//
// Copyright © 2026 Alexander Romanov
// PriceInput.swift, created on 22.12.2026
//

import Foundation

struct PriceInput {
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

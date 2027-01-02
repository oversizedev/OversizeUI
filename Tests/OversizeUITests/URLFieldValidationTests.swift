//
// Copyright © 2027 Alexander Romanov
// URLFieldValidationTests.swift, created on 02.01.2027
//

#if os(iOS) || os(macOS)
@testable import OversizeUI
import Testing

@MainActor
struct URLFieldValidationTests {
    @Test(arguments: [
        ("https://oversize.design", "https://oversize.design"),
        ("oversize.design", "https://oversize.design"),
        ("oversize.design/path?page=1", "https://oversize.design/path?page=1"),
        ("myapp://open", "myapp://open"),
        ("oversize.design/redirect?to=https://example.org", "https://oversize.design/redirect?to=https://example.org"),
        ("mailto:mail@oversize.design", "mailto:mail@oversize.design"),
    ])
    func acceptsAddresses(input: String, expected: String) {
        #expect(URLField.validURL(from: input)?.absoluteString == expected)
    }

    @Test(arguments: ["https://", "hello", "not a url", ".design", "mailto:"])
    func rejectsIncompleteAddresses(input: String) {
        #expect(URLField.validURL(from: input) == nil)
    }
}
#endif

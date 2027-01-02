//
// Copyright © 2026 Alexander Romanov
// FieldMessageTests.swift, created on 31.12.2026
//

@testable import OversizeUI
import Testing

struct FieldMessageTests {
    @Test(arguments: [
        (FieldMessage.helper("Text"), false),
        (.error("Text"), true),
        (.success("Text"), false),
    ])
    func onlyErrorMarksTheFieldInvalid(message: FieldMessage, isError: Bool) {
        #expect(message.isError == isError)
        #expect(message.text == "Text")
    }
}

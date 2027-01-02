//
// Copyright © 2027 Alexander Romanov
// PhoneFieldTest.swift, created on 01.01.2027
//

import XCTest

@MainActor
final class PhoneFieldTest: BaseTest {
    override var controlName: String {
        "PhoneField"
    }

    func testAcceptsDigitsFromThePhonePad() {
        let field: XCUIElement = app.textFields["phoneField"].firstMatch
        XCTAssertTrue(field.waitToAppear())
        XCTAssertEqual(field.placeholderValue, "+1 (000) 000 0000")
        field.tap()
        field.typeText("5550100")

        XCTAssertEqual(field.value as? String, "5550100")
    }
}

//
// Copyright © 2027 Alexander Romanov
// KeyboardToolbarTest.swift, created on 01.01.2027
//

import XCTest

@MainActor
final class KeyboardToolbarTest: BaseTest {
    override var controlName: String {
        "KeyboardToolbar"
    }

    func testClearsTheTextAndDismissesTheKeyboard() {
        let field: XCUIElement = app.textFields["messageField"].firstMatch
        XCTAssertTrue(field.waitToAppear())
        field.tap()
        field.typeText("Hello")

        app.buttons["clearButton"].firstMatch.tap()
        XCTAssertNotEqual(field.value as? String, "Hello")
        XCTAssertTrue(app.keyboards.firstMatch.exists)

        app.buttons["Done"].firstMatch.tap()
        XCTAssertTrue(app.keyboards.firstMatch.waitForNonExistence(timeout: 5))
    }
}

//
// Copyright © 2027 Alexander Romanov
// FieldEditorTest.swift, created on 01.01.2027
//

import XCTest

@MainActor
final class FieldEditorTest: BaseTest {
    override var controlName: String {
        "FieldEditor"
    }

    func testFocusesTheFieldAndSavesTheValue() {
        openEditor()
        let field: XCUIElement = app.textFields.firstMatch
        XCTAssertTrue(field.waitToAppear())
        XCTAssertTrue(app.keyboards.firstMatch.waitToAppear())
        app.typeText(" R")

        app.buttons["saveNameButton"].firstMatch.tap()

        XCTAssertTrue(app.staticTexts["Alexander R"].waitToAppear())
    }

    func testDisablesTheActionForEmptyText() {
        openEditor()
        let field: XCUIElement = app.textFields.firstMatch
        XCTAssertTrue(field.waitToAppear())
        XCTAssertTrue(app.buttons["saveNameButton"].firstMatch.isEnabled)

        field.clearText()

        XCTAssertFalse(app.buttons["saveNameButton"].firstMatch.isEnabled)
    }

    func testCloseKeepsTheValue() {
        openEditor()
        XCTAssertTrue(app.keyboards.firstMatch.waitToAppear())
        app.typeText(" R")
        app.buttons["Close"].firstMatch.tap()

        XCTAssertTrue(app.buttons["saveNameButton"].firstMatch.waitForNonExistence(timeout: 5))
        XCTAssertTrue(app.staticTexts["Alexander"].exists)
    }

    private func openEditor() {
        app.buttons["editNameButton"].firstMatch.tap()
    }
}

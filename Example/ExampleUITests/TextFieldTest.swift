//
// Copyright © 2026 Alexander Romanov
// TextFieldTest.swift, created on 06.09.2026
//

import XCTest

@MainActor
final class TextFieldTest: BaseTest {
    override var controlName: String {
        "TextField"
    }

    func testLaunch() {
        XCTAssertTrue(app.navigationBars[controlName].waitForExistence(timeout: 5))
    }

    func testAcceptsInput() {
        let field: XCUIElement = app.textFields["nameField"].firstMatch
        guard field.waitForExistence(timeout: 5) else {
            XCTFail("nameField not found")
            return
        }
        field.tap()
        field.typeText("Alexander")
        XCTAssertEqual(field.value as? String, "Alexander")
    }

    func testSubmitMovesFocusToTheNextField() {
        let field: XCUIElement = app.textFields["nameField"].firstMatch
        guard field.waitForExistence(timeout: 5) else {
            XCTFail("nameField not found")
            return
        }
        field.tap()
        field.typeText("Alexander\n")
        app.typeText("mail")

        XCTAssertEqual(app.textFields["emailField"].firstMatch.value as? String, "mail")
    }

    func testRevealsPassword() {
        let secureField: XCUIElement = app.secureTextFields["passwordField"].firstMatch
        secureField.scrollIntoView(in: app)
        guard secureField.waitForExistence(timeout: 5) else {
            XCTFail("passwordField not found")
            return
        }
        app.buttons["Show password"].firstMatch.tap()

        XCTAssertTrue(app.textFields["passwordField"].firstMatch.waitForExistence(timeout: 5))
        XCTAssertTrue(app.buttons["Hide password"].firstMatch.exists)
    }

    func testKeepsFocusWhenThePasswordIsRevealed() {
        let secureField: XCUIElement = app.secureTextFields["passwordField"].firstMatch
        secureField.scrollIntoView(in: app)
        XCTAssertTrue(secureField.waitToAppear())
        secureField.tap()
        secureField.typeText("Secret")

        for title in ["Show password", "Hide password", "Show password"] {
            app.buttons[title].firstMatch.tap()
            XCTAssertTrue(app.keyboards.firstMatch.waitToAppear(), title)
        }

        let field: XCUIElement = app.textFields["passwordField"].firstMatch
        XCTAssertTrue(field.waitToAppear())
        app.typeText("99")

        XCTAssertEqual(field.value as? String, "Secret99")
    }

    func testKeepsThePasswordWhenItIsHiddenAgain() {
        let secureField: XCUIElement = app.secureTextFields["passwordField"].firstMatch
        secureField.scrollIntoView(in: app)
        XCTAssertTrue(secureField.waitToAppear())
        secureField.tap()
        secureField.typeText("Secret")

        app.buttons["Show password"].firstMatch.tap()
        app.buttons["Hide password"].firstMatch.tap()
        XCTAssertTrue(app.keyboards.firstMatch.waitToAppear())
        app.typeText("99")
        app.buttons["Show password"].firstMatch.tap()

        let field: XCUIElement = app.textFields["passwordField"].firstMatch
        XCTAssertTrue(field.waitToAppear())
        XCTAssertEqual(field.value as? String, "Secret99")
    }

    func testHelperSwitchesToError() {
        let toggle: XCUIElement = app.buttons["toggleHelperButton"].firstMatch
        guard toggle.waitForExistence(timeout: 5) else {
            XCTFail("toggleHelperButton not found")
            return
        }
        XCTAssertTrue(app.staticTexts["Enter a valid email"].exists)

        toggle.tap()

        XCTAssertTrue(app.staticTexts["Invalid email"].waitForExistence(timeout: 5))

        toggle.tap()

        XCTAssertTrue(app.staticTexts["Email confirmed"].waitForExistence(timeout: 5))
        XCTAssertFalse(app.staticTexts["Invalid email"].exists)
    }
}

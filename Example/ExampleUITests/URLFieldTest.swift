//
// Copyright © 2027 Alexander Romanov
// URLFieldTest.swift, created on 01.01.2027
//

import XCTest

@MainActor
final class URLFieldTest: BaseTest {
    override var controlName: String {
        "URLField"
    }

    private var field: XCUIElement {
        app.textFields["urlField"].firstMatch
    }

    private var urlValue: XCUIElement {
        app.staticTexts["urlValue"].firstMatch
    }

    func testAcceptsAValidURL() {
        enter("https://example.com")

        XCTAssertTrue(urlValue.wait(for: \.label, toEqual: "https://example.com", timeout: 5))
        XCTAssertFalse(app.staticTexts["Invalid URL"].exists)
    }

    func testShowsAnErrorAndKeepsTheText() {
        enter("not a url")

        XCTAssertTrue(app.staticTexts["Invalid URL"].firstMatch.waitToAppear())
        XCTAssertEqual(field.value as? String, "not a url")
        XCTAssertEqual(urlValue.label, "No URL")
    }

    func testFollowsExternalChanges() {
        enter("not a url")
        XCTAssertTrue(app.staticTexts["Invalid URL"].firstMatch.waitToAppear())

        app.buttons["fillURLButton"].firstMatch.tap()
        XCTAssertTrue(urlValue.wait(for: \.label, toEqual: "https://oversize.design", timeout: 5))
        XCTAssertEqual(field.value as? String, "https://oversize.design")
        XCTAssertTrue(app.staticTexts["Invalid URL"].firstMatch.waitForNonExistence(timeout: 5))

        app.buttons["resetURLButton"].firstMatch.tap()
        XCTAssertTrue(urlValue.wait(for: \.label, toEqual: "No URL", timeout: 5))
        XCTAssertNotEqual(field.value as? String, "https://oversize.design")
    }

    private func enter(_ text: String) {
        XCTAssertTrue(field.waitToAppear())
        field.tap()
        field.typeText(text + "\n")
    }
}

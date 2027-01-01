//
// Copyright © 2027 Alexander Romanov
// DateFieldTest.swift, created on 01.01.2027
//

import XCTest

@MainActor
final class DateFieldTest: BaseTest {
    override var controlName: String {
        "DateField"
    }

    func testConfirmsAnOptionalDate() {
        let field: XCUIElement = app.buttons["optionalDateField"].firstMatch
        XCTAssertTrue(field.waitToAppear())
        XCTAssertEqual(field.label, "Optional date")
        field.tap()
        XCTAssertTrue(app.datePickers.firstMatch.waitToAppear())
        app.buttons["Done"].firstMatch.tap()

        let filled = NSPredicate(format: "label BEGINSWITH %@", "Optional date, ")
        wait(for: [expectation(for: filled, evaluatedWith: field)], timeout: 5)
    }

    func testCloseKeepsTheDateEmpty() {
        let field: XCUIElement = app.buttons["optionalDateField"].firstMatch
        XCTAssertTrue(field.waitToAppear())
        field.tap()
        XCTAssertTrue(app.datePickers.firstMatch.waitToAppear())
        app.buttons["Close"].firstMatch.tap()

        XCTAssertTrue(app.datePickers.firstMatch.waitForNonExistence(timeout: 5))
        XCTAssertEqual(field.label, "Optional date")
    }
}

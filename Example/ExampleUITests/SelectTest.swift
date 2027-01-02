//
// Copyright © 2026 Alexander Romanov
// SelectTest.swift, created on 06.09.2026
//

import XCTest

@MainActor
final class SelectTest: BaseTest {
    override var controlName: String {
        "Select"
    }

    func testLaunch() {
        XCTAssertTrue(app.navigationBars[controlName].waitForExistence(timeout: 5))
    }

    func testAnnouncesLabelAndValue() {
        let field: XCUIElement = app.buttons["selectField"].firstMatch
        guard field.waitForExistence(timeout: 5) else {
            XCTFail("selectField not found")
            return
        }
        XCTAssertTrue(field.label.contains("Select"), field.label)
        XCTAssertTrue(field.label.contains("One"), field.label)
    }

    func testSelectsAnOption() {
        let field: XCUIElement = app.buttons["selectField"].firstMatch
        guard field.waitForExistence(timeout: 5) else {
            XCTFail("selectField not found")
            return
        }
        field.tap()

        let option: XCUIElement = app.buttons.matching(NSPredicate(format: "label CONTAINS %@", "Three")).firstMatch
        XCTAssertTrue(option.waitForExistence(timeout: 5))
        option.tap()

        let expectation = expectation(
            for: NSPredicate(format: "label CONTAINS %@", "Three"),
            evaluatedWith: field
        )
        wait(for: [expectation], timeout: 5)
    }

    func testOptionRowsHaveMargins() {
        let field: XCUIElement = app.buttons["selectField"].firstMatch
        XCTAssertTrue(field.waitToAppear())
        field.tap()

        let option: XCUIElement = app.buttons.matching(NSPredicate(format: "label == %@", "Three")).firstMatch
        XCTAssertTrue(option.waitToAppear())
        XCTAssertGreaterThanOrEqual(option.frame.height, 44)
    }
}

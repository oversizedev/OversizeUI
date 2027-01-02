//
// Copyright © 2026 Alexander Romanov
// SnackbarTest.swift, created on 06.09.2026
//

import XCTest

@MainActor
final class SnackbarTest: BaseTest {
    override var controlName: String {
        "Snackbar"
    }

    func testLaunch() {
        XCTAssertTrue(app.navigationBars[controlName].waitForExistence(timeout: 5))
    }

    func testShowsASnackbarPresentedFromTheStart() {
        XCTAssertTrue(app.staticTexts["Changes saved"].firstMatch.waitToAppear())
        XCTAssertTrue(app.buttons["Undo"].firstMatch.isHittable)
    }

    func testHidesAndShowsAgain() {
        let snackbar: XCUIElement = app.staticTexts["Visible"].firstMatch
        let toggle: XCUIElement = app.buttons["toggleSnackbarButton"].firstMatch
        XCTAssertTrue(snackbar.waitToAppear())

        toggle.tap()
        XCTAssertTrue(snackbar.waitForNonExistence(timeout: 5))

        toggle.tap()
        XCTAssertTrue(snackbar.waitToAppear())
    }
}

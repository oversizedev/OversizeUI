//
// Copyright © 2026 Alexander Romanov
// ButtonTest.swift, created on 06.09.2026
//

import XCTest

@MainActor
final class ButtonTest: BaseTest {
    override var controlName: String {
        "Buttons"
    }

    func testLaunch() {
        XCTAssertTrue(app.navigationBars[controlName].waitForExistence(timeout: 5))
    }

    func testStylesAreRendered() {
        for title in ["Primary", "Secondary", "Tertiary", "Quaternary"] {
            XCTAssertTrue(app.buttons[title].firstMatch.exists, "Missing \(title) button")
        }
    }

    func testButtonIsTappable() {
        let button: XCUIElement = app.buttons["Primary"].firstMatch
        XCTAssertTrue(button.waitForExistence(timeout: 5))
        button.tap()
        XCTAssertTrue(app.navigationBars[controlName].exists)
    }

    func testKeepsTheLabelWhileLoading() {
        let button: XCUIElement = app.buttons["loadingButton"].firstMatch
        button.scrollIntoView(in: app)
        XCTAssertTrue(button.waitToAppear())
        XCTAssertEqual(button.label, "Load")
        button.scrollIntoViewAndTap(in: app)

        XCTAssertTrue(app.activityIndicators.firstMatch.waitToAppear())
        XCTAssertTrue(button.label.contains("Load"), button.label)
    }

    func testWidth() {
        let fit: XCUIElement = app.buttons["fitButton"].firstMatch
        let fill: XCUIElement = app.buttons["fillButton"].firstMatch
        XCTAssertTrue(fit.waitToAppear())

        XCTAssertGreaterThan(fill.frame.width, fit.frame.width * 2)
    }

    func testDisabledButtonsAreNotEnabled() {
        app.buttons["Disabled primary"].firstMatch.scrollIntoView(in: app)
        XCTAssertTrue(app.buttons["Disabled primary"].firstMatch.waitToAppear())
        XCTAssertFalse(app.buttons["Disabled primary"].firstMatch.isEnabled)
    }
}

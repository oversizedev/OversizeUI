//
// Copyright © 2027 Alexander Romanov
// HUDTest.swift, created on 01.01.2027
//

import XCTest

@MainActor
final class HUDTest: BaseTest {
    override var controlName: String {
        "HUD"
    }

    func testAppearsAndHidesItself() {
        let hud: XCUIElement = app.staticTexts["Copied to clipboard"].firstMatch
        XCTAssertFalse(hud.exists)

        app.buttons["showHUDButton"].firstMatch.tap()

        XCTAssertTrue(hud.waitToAppear())
        XCTAssertTrue(hud.waitForNonExistence(timeout: 10))
    }

    func testShowsContentPresentedFromTheStart() {
        XCTAssertTrue(app.staticTexts["Copied"].firstMatch.waitToAppear())
    }

    func testSecondPresentationIsNotHiddenByTheFirstTimer() {
        let show: XCUIElement = app.buttons["showHUDButton"].firstMatch
        XCTAssertTrue(show.waitToAppear())
        show.tap()
        _ = XCTWaiter.wait(for: [expectation(description: "The first timer is running")], timeout: 2)
        app.buttons["hideHUDButton"].firstMatch.tap()
        show.tap()

        let duration: XCUIElement = app.staticTexts["visibleSeconds"].firstMatch
        XCTAssertTrue(duration.wait(for: \.label, toEqual: "Visible for 5 s", timeout: 10), duration.label)
    }
}

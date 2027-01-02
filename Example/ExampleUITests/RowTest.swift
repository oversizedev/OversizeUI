//
// Copyright © 2026 Alexander Romanov
// RowTest.swift, created on 06.09.2026
//

import XCTest

@MainActor
final class RowTest: BaseTest {
    override var controlName: String {
        "Row"
    }

    func testLaunch() {
        XCTAssertTrue(app.navigationBars[controlName].waitForExistence(timeout: 5))
    }

    func testTogglesTheTrailingControl() {
        let toggle: XCUIElement = app.switches["rowToggle"].firstMatch
        XCTAssertTrue(toggle.waitToAppear())
        XCTAssertEqual(toggle.value as? String, "1")

        toggle.switches.firstMatch.tap()

        XCTAssertEqual(toggle.value as? String, "0")
    }

    func testClearButtonDoesNotRunTheRowAction() {
        let clear: XCUIElement = app.buttons["Clear"].firstMatch
        clear.scrollIntoView(in: app)
        XCTAssertTrue(clear.waitToAppear())
        clear.tap()

        XCTAssertTrue(app.descendants(matching: .any)
            .matching(NSPredicate(format: "label CONTAINS %@", "Cleared")).firstMatch.waitToAppear())

        app.buttons.matching(NSPredicate(format: "label CONTAINS %@", "Filter")).firstMatch
            .coordinate(withNormalizedOffset: CGVector(dx: 0.2, dy: 0.5)).tap()

        XCTAssertTrue(app.descendants(matching: .any)
            .matching(NSPredicate(format: "label CONTAINS %@", "Opened")).firstMatch.waitToAppear())
    }
}

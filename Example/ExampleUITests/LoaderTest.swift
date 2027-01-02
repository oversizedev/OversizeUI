//
// Copyright © 2026 Alexander Romanov
// LoaderTest.swift, created on 06.09.2026
//

import XCTest

@MainActor
final class LoaderTest: BaseTest {
    override var controlName: String {
        "Loader"
    }

    func testLaunch() {
        XCTAssertTrue(app.navigationBars[controlName].waitForExistence(timeout: 5))
    }

    func testLoadingButtonIgnoresTaps() {
        let button: XCUIElement = app.buttons["loadingButton"].firstMatch
        let count: XCUIElement = app.staticTexts["saveCount"].firstMatch
        XCTAssertTrue(button.waitToAppear())

        button.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5)).tap()
        XCTAssertEqual(count.label, "Saved 0 times")

        app.buttons["toggleLoadingButton"].firstMatch.tap()
        button.tap()
        XCTAssertTrue(count.wait(for: \.label, toEqual: "Saved 1 times", timeout: 5))
    }
}

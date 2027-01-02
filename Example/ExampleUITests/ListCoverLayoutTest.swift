//
// Copyright © 2026 Alexander Romanov
// ListCoverLayoutTest.swift, created on 06.09.2026
//

import XCTest

@MainActor
final class ListCoverLayoutTest: BaseTest {
    override var controlName: String {
        "ListCoverLayout"
    }

    func testLaunch() {
        XCTAssertTrue(app.navigationBars[controlName].waitForExistence(timeout: 5))
    }

    func testScrollsWhenSwipeStartsOnTheCover() {
        let row: XCUIElement = app.staticTexts["Track 1"].firstMatch
        XCTAssertTrue(row.waitToAppear())
        let initialPosition = row.frame.minY

        let cover = app.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.35))
        cover.press(forDuration: 0.05, thenDragTo: app.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.15)))

        XCTAssertTrue(!row.exists || row.frame.minY < initialPosition - 50)
    }
}

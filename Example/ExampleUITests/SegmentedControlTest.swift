//
// Copyright © 2026 Alexander Romanov
// SegmentedControlTest.swift, created on 06.09.2026
//

import XCTest

@MainActor
final class SegmentedControlTest: BaseTest {
    override var controlName: String {
        "SegmentedControl"
    }

    func testLaunch() {
        XCTAssertTrue(app.navigationBars[controlName].waitForExistence(timeout: 5))
    }

    func testSelectsAnotherSegment() {
        let segment: XCUIElement = app.buttons["Two"].firstMatch
        guard segment.waitForExistence(timeout: 5) else {
            XCTFail("Segment Two not found")
            return
        }

        segment.tap()

        XCTAssertTrue(segment.isSelected)
        XCTAssertTrue(app.navigationBars[controlName].exists)
    }

    func testFollowsExternalSelection() {
        let button: XCUIElement = app.buttons["selectThreeButton"].firstMatch
        guard button.waitForExistence(timeout: 5) else {
            XCTFail("selectThreeButton not found")
            return
        }
        XCTAssertTrue(app.buttons["One"].firstMatch.isSelected)

        button.tap()

        XCTAssertTrue(app.buttons["Three"].firstMatch.isSelected)
        XCTAssertFalse(app.buttons["One"].firstMatch.isSelected)
    }

    func testScrollsTheSelectedSegmentIntoView() {
        let segments = app.buttons.matching(NSPredicate(format: "label == %@", "At the end of the month"))
        let segment: XCUIElement = segments.element(boundBy: 1)
        segment.scrollIntoView(in: app)
        let scrollViews = app.scrollViews.containing(.button, identifier: "At the end of the month")
        let visibleArea = scrollViews.element(boundBy: scrollViews.count - 1).frame
        app.buttons.matching(NSPredicate(format: "label == %@", "Once in two weeks")).element(boundBy: 1).tap()
        XCTAssertGreaterThan(segment.frame.maxX, visibleArea.maxX)

        segments.element(boundBy: 0).tap()

        let expectation = expectation(
            for: NSPredicate { _, _ in segment.frame.maxX <= visibleArea.maxX + 1 },
            evaluatedWith: segment
        )
        wait(for: [expectation], timeout: 5)
    }
}

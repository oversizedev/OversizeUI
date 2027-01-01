//
// Copyright © 2026 Alexander Romanov
// GridSelectTest.swift, created on 06.09.2026
//

import XCTest

@MainActor
final class GridSelectTest: BaseTest {
    override var controlName: String {
        "GridSelect"
    }

    func testLaunch() {
        XCTAssertTrue(app.navigationBars[controlName].waitForExistence(timeout: 5))
    }

    func testSelectsAnotherOption() {
        let option: XCUIElement = app.buttons["Xcode"].firstMatch
        XCTAssertTrue(option.waitToAppear())
        XCTAssertFalse(option.isSelected)

        option.tap()

        XCTAssertTrue(option.wait(for: \.isSelected, toEqual: true, timeout: 5))
        XCTAssertFalse(app.buttons["Swift"].firstMatch.isSelected)
    }

    func testFollowsExternalSelection() {
        let button: XCUIElement = app.buttons["selectIOSButton"].firstMatch
        XCTAssertTrue(button.waitToAppear())
        XCTAssertTrue(app.buttons["Swift"].firstMatch.isSelected)

        button.tap()

        XCTAssertTrue(app.buttons["iOS"].firstMatch.wait(for: \.isSelected, toEqual: true, timeout: 5))
        XCTAssertFalse(app.buttons["Swift"].firstMatch.isSelected)
    }

    func testShowsAnAddedOption() {
        let button: XCUIElement = app.buttons["addOptionButton"].firstMatch
        XCTAssertTrue(button.waitToAppear())
        button.tap()

        let option: XCUIElement = app.buttons["Option 5"].firstMatch
        XCTAssertTrue(option.waitToAppear())
        option.tap()
        XCTAssertTrue(option.wait(for: \.isSelected, toEqual: true, timeout: 5))
    }

    func testSelectsOnlyOneOfEqualItems() {
        let items: XCUIElementQuery = app.buttons.matching(NSPredicate(format: "label == %@", "Same"))
        items.element(boundBy: 1).scrollIntoView(in: app)
        XCTAssertTrue(items.element(boundBy: 1).isSelected)

        items.element(boundBy: 0).tap()

        XCTAssertTrue(items.element(boundBy: 0).wait(for: \.isSelected, toEqual: true, timeout: 5))
        XCTAssertFalse(items.element(boundBy: 1).isSelected)
    }
}

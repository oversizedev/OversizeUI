//
// Copyright © 2026 Alexander Romanov
// ColorSelectorTest.swift, created on 06.09.2026
//

import XCTest

@MainActor
final class ColorSelectorTest: BaseTest {
    override var controlName: String {
        "ColorSelector"
    }

    func testLaunch() {
        XCTAssertTrue(app.navigationBars[controlName].waitForExistence(timeout: 5))
    }

    func testExposesColorsAsSelectableButtons() {
        let colors: XCUIElementQuery = app.otherElements["gridColorSelector"].firstMatch.buttons
        XCTAssertTrue(colors.firstMatch.waitToAppear())
        let blue: XCUIElement = colors.element(boundBy: 3)
        let red: XCUIElement = colors.element(boundBy: 1)
        XCTAssertTrue(blue.isSelected)
        XCTAssertFalse(red.label.isEmpty)

        red.tap()

        XCTAssertTrue(red.wait(for: \.isSelected, toEqual: true, timeout: 5))
        XCTAssertFalse(blue.isSelected)
    }
}

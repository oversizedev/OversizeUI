//
// Copyright © 2027 Alexander Romanov
// RatingPickerTest.swift, created on 01.01.2027
//

import XCTest

@MainActor
final class RatingPickerTest: BaseTest {
    override var controlName: String {
        "RatingPicker"
    }

    func testSelectsAndClearsTheRating() {
        let value: XCUIElement = app.staticTexts["ratingValue"].firstMatch
        let star: XCUIElement = app.buttons["Rating: 4"].firstMatch
        XCTAssertTrue(star.waitToAppear())
        XCTAssertEqual(value.label, "No rating")

        star.tap()
        XCTAssertTrue(value.wait(for: \.label, toEqual: "Selected: 4", timeout: 5))
        XCTAssertTrue(star.isSelected)
        XCTAssertFalse(app.buttons["Rating: 3"].firstMatch.isSelected)

        star.tap()
        XCTAssertTrue(value.wait(for: \.label, toEqual: "No rating", timeout: 5))
    }
}

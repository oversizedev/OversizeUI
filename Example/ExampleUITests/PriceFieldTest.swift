//
// Copyright © 2027 Alexander Romanov
// PriceFieldTest.swift, created on 01.01.2027
//

import XCTest

final class PriceFieldTest: BaseTest {
    override var controlName: String {
        "PriceField"
    }

    func testTapNextToTheTextFocusesTheField() {
        let field = app.textFields["Price"].firstMatch
        XCTAssertTrue(field.waitForExistence(timeout: 10))

        field.coordinate(withNormalizedOffset: CGVector(dx: 1, dy: 0.5))
            .withOffset(CGVector(dx: 10, dy: 0))
            .tap()
        XCTAssertTrue(app.keyboards.firstMatch.waitForExistence(timeout: 10))

        app.typeText("1234")
        XCTAssertEqual(field.value as? String, "1 234")
    }
}

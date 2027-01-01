//
// Copyright © 2027 Alexander Romanov
// MultiSelectTest.swift, created on 01.01.2027
//

import XCTest

@MainActor
final class MultiSelectTest: BaseTest {
    override var controlName: String {
        "MultiSelect"
    }

    func testSelectsSeveralOptionsAndClearsThem() {
        let field: XCUIElement = app.buttons["multiSelectField"].firstMatch
        XCTAssertTrue(field.waitToAppear())
        XCTAssertEqual(field.label, "Languages")
        field.tap()

        option("Swift").tap()
        option("Go").tap()
        XCTAssertTrue(option("Swift").isSelected)
        XCTAssertFalse(option("Rust").isSelected)
        app.buttons["Close"].firstMatch.tap()

        XCTAssertTrue(field.wait(for: \.label, toEqual: "Languages, Swift, Go", timeout: 5), field.label)

        field.tap()
        option("Swift").tap()
        option("Go").tap()
        app.buttons["Close"].firstMatch.tap()

        XCTAssertTrue(field.wait(for: \.label, toEqual: "Languages", timeout: 5), field.label)
    }

    func testShowsErrorWhenNothingIsSelected() {
        let field: XCUIElement = app.buttons["preselectedField"].firstMatch
        XCTAssertTrue(field.waitToAppear())
        XCTAssertEqual(field.label, "Preselected, Swift, Rust")
        field.tap()
        option("Swift").tap()
        option("Rust").tap()
        app.buttons["Close"].firstMatch.tap()

        XCTAssertTrue(app.staticTexts["Choose a language"].waitToAppear())
    }

    func testShowsUnavailableContentWithoutOptions() {
        let field: XCUIElement = app.buttons["emptyMultiSelectField"].firstMatch
        XCTAssertTrue(field.waitToAppear())
        field.tap()

        XCTAssertTrue(app.staticTexts["Nothing to choose from"].waitToAppear())
    }

    func testPickerDeselectsAfterReturningFromAnotherScreen() {
        app.buttons["openPickerButton"].firstMatch.tap()
        XCTAssertTrue(option("Swift").waitToAppear())
        XCTAssertTrue(option("Swift").isSelected)

        app.buttons["pickerDetailsButton"].firstMatch.tap()
        XCTAssertTrue(app.navigationBars["Details"].waitToAppear())
        app.buttons["BackButton"].firstMatch.tap()

        XCTAssertTrue(option("Swift").waitToAppear())
        option("Swift").tap()

        XCTAssertTrue(option("Swift").wait(for: \.isSelected, toEqual: false, timeout: 5))
    }

    private func option(_ title: String) -> XCUIElement {
        app.buttons.matching(NSPredicate(format: "label == %@", title)).firstMatch
    }
}

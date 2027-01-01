//
// Copyright © 2027 Alexander Romanov
// TextEditorTest.swift, created on 01.01.2027
//

import XCTest

@MainActor
final class TextEditorTest: BaseTest {
    override var controlName: String {
        "TextEditor"
    }

    func testAcceptsSeveralLines() {
        let editor: XCUIElement = app.textViews["notesEditor"].firstMatch
        XCTAssertTrue(editor.waitToAppear())
        editor.tap()
        editor.typeText("One\nTwo")

        XCTAssertEqual(editor.value as? String, "One\nTwo")
    }

    func testKeepsTheLabelWhenFilled() {
        let editor: XCUIElement = app.textViews["reviewEditor"].firstMatch
        XCTAssertTrue(editor.waitToAppear())
        XCTAssertEqual(editor.label, "Review")
        editor.tap()
        editor.typeText("Good")

        XCTAssertEqual(editor.label, "Review")
    }
}

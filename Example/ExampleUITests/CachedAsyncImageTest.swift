//
// Copyright © 2027 Alexander Romanov
// CachedAsyncImageTest.swift, created on 01.01.2027
//

import XCTest

@MainActor
final class CachedAsyncImageTest: BaseTest {
    override var controlName: String {
        "CachedAsyncImage"
    }

    func testShowsEveryPhase() {
        XCTAssertTrue(app.images["embeddedImage"].firstMatch.waitToAppear())
        XCTAssertEqual(app.images["embeddedImage"].firstMatch.label, "Loaded")
        XCTAssertTrue(app.staticTexts["Failed"].firstMatch.waitToAppear())
        XCTAssertTrue(app.staticTexts["No image"].firstMatch.exists)
    }
}

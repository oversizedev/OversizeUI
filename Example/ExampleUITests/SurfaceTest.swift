//
// Copyright © 2026 Alexander Romanov
// SurfaceTest.swift, created on 06.09.2026
//

import XCTest

@MainActor
final class SurfaceTest: BaseTest {
    override var controlName: String {
        "Surface"
    }

    func testLaunch() {
        XCTAssertTrue(app.navigationBars[controlName].waitForExistence(timeout: 5))
    }

    func testRunsTheActionFromAnyPoint() {
        let surface: XCUIElement = app.buttons["actionSurface"].firstMatch
        XCTAssertTrue(surface.waitToAppear())
        XCTAssertTrue(surface.label.contains("Opened 0"), surface.label)

        surface.scrollIntoViewAndTap(in: app)
        surface.coordinate(withNormalizedOffset: CGVector(dx: 0.95, dy: 0.9)).tap()

        let opened = NSPredicate(format: "label CONTAINS %@", "Opened 2")
        wait(for: [expectation(for: opened, evaluatedWith: surface)], timeout: 5)
    }
}

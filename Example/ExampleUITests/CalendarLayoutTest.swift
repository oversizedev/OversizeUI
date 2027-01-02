//
// Copyright © 2027 Alexander Romanov
// CalendarLayoutTest.swift, created on 01.01.2027
//

import XCTest

@MainActor
final class CalendarLayoutTest: BaseTest {
    override var controlName: String {
        "CalendarLayout"
    }

    func testSelectsADay() {
        XCTAssertTrue(app.staticTexts["Selected day"].firstMatch.waitToAppear())
        let calendar = Calendar.current
        let number = calendar.component(.day, from: .init()) == 15 ? 16 : 15
        let date = calendar.date(bySetting: .day, value: number, of: startOfMonth) ?? .init()
        let label = date.formatted(date: .complete, time: .omitted)
        let day: XCUIElement = app.buttons[label].firstMatch
        XCTAssertTrue(day.waitToAppear(), label)
        XCTAssertFalse(day.isSelected)

        day.tap()

        XCTAssertTrue(day.wait(for: \.isSelected, toEqual: true, timeout: 5))
        XCTAssertTrue(app.staticTexts[label].firstMatch.waitToAppear())
    }

    func testOpensTheMonthPicker() {
        let year = String(Calendar.current.component(.year, from: .init()))
        let title: XCUIElement = app.buttons.matching(NSPredicate(format: "label CONTAINS %@", year)).firstMatch
        XCTAssertTrue(title.waitToAppear())
        title.tap()

        XCTAssertTrue(app.buttons["Close"].firstMatch.waitToAppear())
    }

    private var startOfMonth: Date {
        Calendar.current.dateInterval(of: .month, for: .init())?.start ?? .init()
    }
}

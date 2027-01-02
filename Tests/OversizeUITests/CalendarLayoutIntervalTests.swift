//
// Copyright © 2027 Alexander Romanov
// CalendarLayoutIntervalTests.swift, created on 02.01.2027
//

import Foundation
@testable import OversizeUI
import Testing

struct CalendarLayoutIntervalTests {
    private var calendar: Calendar {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = .gmt
        return calendar
    }

    @Test(arguments: [
        (1, false),
        (2, true),
        (10, true),
        (20, true),
        (21, false),
    ])
    func containsEveryDayTouchedByTheInterval(day: Int, isContained: Bool) throws {
        let start = try #require(calendar.date(from: DateComponents(year: 2026, month: 7, day: 2, hour: 18)))
        let end = try #require(calendar.date(from: DateComponents(year: 2026, month: 7, day: 20, hour: 9)))
        let date = try #require(calendar.date(from: DateComponents(year: 2026, month: 7, day: day)))

        #expect(DateInterval(start: start, end: end).containsDay(date, calendar: calendar) == isContained)
    }

    @Test
    func keepsTheSelectedDateInsideTheInterval() throws {
        let start = try #require(calendar.date(from: DateComponents(year: 2026, month: 7, day: 2, hour: 18)))
        let end = try #require(calendar.date(from: DateComponents(year: 2026, month: 7, day: 20, hour: 9)))
        let firstDay = try #require(calendar.date(from: DateComponents(year: 2026, month: 7, day: 2)))
        let middleDay = try #require(calendar.date(from: DateComponents(year: 2026, month: 7, day: 10)))
        let interval = DateInterval(start: start, end: end)

        #expect(interval.clamped(firstDay) == start)
        #expect(interval.clamped(middleDay) == middleDay)
    }
}

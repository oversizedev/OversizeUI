//
// Copyright © 2026 Alexander Romanov
// ThemeSettingsTests.swift, created on 31.12.2026
//

import Observation
@testable import OversizeUI
import SwiftUI
import Synchronization
import Testing

@Suite(.serialized)
struct ThemeSettingsTests {
    @Test
    func changeInOneInstanceNotifiesReadersOfAnother() {
        let initial = ThemeSettings().fontTitle
        defer { ThemeSettings().fontTitle = initial }
        let isNotified = Atomic(false)

        withObservationTracking {
            _ = ThemeSettings().fontTitle
        } onChange: {
            isNotified.store(true, ordering: .relaxed)
        }
        ThemeSettings().fontTitle = .serif

        let wasNotified = isNotified.load(ordering: .relaxed)
        #expect(wasNotified)
        #expect(ThemeSettings().fontTitle == .serif)
    }

    @Test
    func changeOfAnotherSettingDoesNotNotify() {
        let initial = ThemeSettings().borderSize
        defer { ThemeSettings().borderSize = initial }
        let isNotified = Atomic(false)

        withObservationTracking {
            _ = ThemeSettings().fontParagraph
        } onChange: {
            isNotified.store(true, ordering: .relaxed)
        }
        ThemeSettings().borderSize = 2

        let wasNotified = isNotified.load(ordering: .relaxed)
        #expect(!wasNotified)
    }

    @Test
    func directWriteToUserDefaultsNotifies() {
        let key = ThemeSettingsNames.borderButtons
        let initial = ThemeSettings().borderButtons
        defer { UserDefaults.standard.set(initial, forKey: key) }
        let isNotified = Atomic(false)

        withObservationTracking {
            _ = ThemeSettings().borderButtons
        } onChange: {
            isNotified.store(true, ordering: .relaxed)
        }
        UserDefaults.standard.set(!initial, forKey: key)

        let wasNotified = isNotified.load(ordering: .relaxed)
        #expect(wasNotified)
        #expect(ThemeSettings().borderButtons == !initial)
    }

    @Test
    func writeThroughAnotherUserDefaultsInstanceNotifies() throws {
        let key = ThemeSettingsNames.borderTextFields
        let initial = ThemeSettings().borderTextFields
        defer { UserDefaults.standard.set(initial, forKey: key) }
        let defaults = try #require(UserDefaults(suiteName: nil))
        let isNotified = Atomic(false)

        withObservationTracking {
            _ = ThemeSettings().borderTextFields
        } onChange: {
            isNotified.store(true, ordering: .relaxed)
        }
        defaults.set(!initial, forKey: key)

        let wasNotified = isNotified.load(ordering: .relaxed)
        #expect(wasNotified)
        #expect(ThemeSettings().borderTextFields == !initial)
    }

    @Test
    func projectedBindingWritesTheStoredValue() {
        let initial = ThemeSettings().borderSurface
        defer { ThemeSettings().borderSurface = initial }

        ThemeSettings().$borderSurface.wrappedValue = !initial

        #expect(ThemeSettings().borderSurface == !initial)
        #expect(UserDefaults.standard.bool(forKey: ThemeSettingsNames.borderSurface) == !initial)
    }
}

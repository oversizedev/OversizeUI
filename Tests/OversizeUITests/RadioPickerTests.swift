//
// Copyright © 2027 Alexander Romanov
// RadioPickerTests.swift, created on 02.01.2027
//

#if os(iOS)
@testable import OversizeUI
import SwiftUI
import Testing
import UIKit

@MainActor
struct RadioPickerTests {
    @Test
    func boundSelectionIsShownOnAppear() async throws {
        let first = try await snapshot(selection: "One")
        let second = try await snapshot(selection: "Two")

        #expect(first != second)
    }

    @Test
    func unmatchedSelectionShowsTheFirstElementByDefault() async throws {
        let first = try await snapshot(selection: "One")
        let unmatched = try await snapshot(selection: "")

        #expect(first == unmatched)
    }

    @Test
    func unmatchedSelectionShowsNothingWithoutDefaultSelection() async throws {
        let first = try await snapshot(selection: "One")
        let unmatched = try await snapshot(selection: "", defaultSelection: false)

        #expect(first != unmatched)
    }

    private func snapshot(selection: String, defaultSelection: Bool = true) async throws -> Data {
        let picker = RadioPicker(
            ["One", "Two"],
            selection: .constant(selection),
            defaultSelection: defaultSelection
        ) { item in
            Text(item)
        }
        let controller = UIHostingController(rootView: picker)
        let bounds = CGRect(x: 0, y: 0, width: 320, height: 200)
        let window = UIWindow(frame: bounds)
        window.rootViewController = controller
        window.isHidden = false
        defer { window.isHidden = true }

        try await Task.sleep(for: .milliseconds(500))
        window.layoutIfNeeded()

        return UIGraphicsImageRenderer(bounds: bounds).pngData { context in
            window.layer.render(in: context.cgContext)
        }
    }
}
#endif

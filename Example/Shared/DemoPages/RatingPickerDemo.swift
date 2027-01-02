//
// Copyright © 2027 Alexander Romanov
// RatingPickerDemo.swift, created on 01.01.2027
//

import OversizeUI
import SwiftUI

struct RatingPickerDemo: View {
    @State private var rating: Int?

    var body: some View {
        DemoScreen("RatingPicker") {
            DemoSectionView("Rating") {
                RatingPickerView("Rating", rating: $rating)

                Text(rating.map { "Selected: \($0)" } ?? "No rating")
                    .accessibilityIdentifier("ratingValue")
            }
        }
    }
}

#Preview {
    NavigationStack {
        RatingPickerDemo()
    }
}

//
// Copyright © 2026 Alexander Romanov
// RatingPickerView.swift, created on 27.12.2026
//

import SwiftUI

public struct RatingPickerView: View {
    @Binding private var rating: Int?
    private let title: String
    private let range = 1 ... 5

    public init(_ title: String, rating: Binding<Int?>) {
        self.title = title
        _rating = rating
    }

    public var body: some View {
        Surface {
            VStack(alignment: .leading, spacing: .xSmall) {
                Text(title)
                    .subheadline(.semibold)
                    .onSurfaceTertiary()
                    .accessibilityHidden(true)
                HStack(spacing: .zero) {
                    ForEach(range, id: \.self) { score in
                        starButton(score)
                    }
                }
            }
        }
        .surfaceBackgroundColor(.surfaceSecondary)
        .surfaceContentMargins(.small)
        .accessibilityElement(children: .contain)
        .accessibilityLabel(title)
    }

    private func starButton(_ score: Int) -> some View {
        Button {
            rating = rating == score ? nil : score
        } label: {
            Icon(Image.Base.Star.fill)
                .iconColor((rating ?? 0) >= score ? Color.warning : Color.onSurfaceTertiary)
                .frame(maxWidth: .infinity, minHeight: 44)
                .contentShape(Rectangle())
        }
        .buttonStyle(.scale)
        .accessibilityLabel("\(title): \(score)")
        .accessibilityAddTraits(rating == score ? .isSelected : [])
    }
}

#Preview {
    @Previewable @State var rating: Int? = 4

    RatingPickerView("Rating", rating: $rating)
        .padding(.medium)
}

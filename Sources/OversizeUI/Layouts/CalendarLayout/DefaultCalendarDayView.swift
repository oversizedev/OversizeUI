//
// Copyright © 2026 Alexander Romanov
// DefaultCalendarDayView.swift, created on 30.08.2026
//

import SwiftUI

@available(iOS 17.0, *)
public struct DefaultCalendarDayView: View {
    let date: Date
    @Binding var selection: Date
    @Environment(\.calendar) private var calendar
    @ScaledMetric(relativeTo: .callout) private var selectionSize: CGFloat = 40

    public init(date: Date, selection: Binding<Date>) {
        self.date = date
        _selection = selection
    }

    public var body: some View {
        Text(date.formatted(.dateTime.day()))
            .callout(.semibold)
            .foregroundColor(foregroundColor)
            .background {
                Circle()
                    .fill(selectionCircleFillColor)
                    .frame(width: min(selectionSize, 52), height: min(selectionSize, 52))
            }
            .padding(.vertical, .xxSmall)
            .contentShape(Rectangle())
            .accessibilityLabel(date.formatted(date: .complete, time: .omitted))
            .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    private var isSelected: Bool {
        calendar.isDate(date, inSameDayAs: selection)
    }

    private var isToday: Bool {
        calendar.isDate(date, inSameDayAs: Date())
    }

    private var foregroundColor: Color {
        if isSelected {
            .onPrimary
        } else if isToday {
            .onSurfaceSecondary
        } else {
            .onSurfacePrimary
        }
    }

    private var selectionCircleFillColor: Color {
        if isSelected {
            .accent
        } else if isToday {
            .surfaceTertiary
        } else {
            .clear
        }
    }
}

// MARK: - Previews

@available(iOS 17.0, *)
private struct DefaultCalendarDayViewPreview: View {
    @State private var selection: Date = .init()

    var body: some View {
        HStack(spacing: .small) {
            DefaultCalendarDayView(date: selection, selection: $selection)

            DefaultCalendarDayView(
                date: Calendar.current.date(byAdding: .day, value: 1, to: selection) ?? selection,
                selection: $selection
            )

            DefaultCalendarDayView(
                date: Calendar.current.date(byAdding: .day, value: 2, to: selection) ?? selection,
                selection: $selection
            )
        }
        .padding()
    }
}

@available(iOS 17.0, *)
#Preview {
    DefaultCalendarDayViewPreview()
}

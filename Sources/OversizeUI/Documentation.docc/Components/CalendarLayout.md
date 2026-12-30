# ``OversizeUI/CalendarLayout``

@Metadata {
    @DocumentationExtension(mergeBehavior: override)
}

A scrollable month calendar above sectioned content.

## Overview

``CalendarLayout`` renders a month grid over a date interval and lets you supply the view for each
day. Content below the calendar is built from native `Section`s, exactly as in ``Layout``.

> Availability: iOS only.

## Basic Usage

```swift
struct EventsView: View {
    @State private var selection = Date()

    private var interval: DateInterval {
        let calendar = Calendar.current
        let start = calendar.date(byAdding: .month, value: -6, to: Date()) ?? Date()
        let end = calendar.date(byAdding: .month, value: 6, to: Date()) ?? Date()
        return DateInterval(start: start, end: end)
    }

    var body: some View {
        NavigationStack {
            CalendarLayout(interval: interval, selection: $selection) {
                Section("Events") {
                    Row(selection.formatted(date: .abbreviated, time: .omitted))
                }
            }
        }
    }
}
```

## Custom Day View

``DefaultCalendarDayView`` handles selection and today highlighting. Pass a `day` closure to use any
view instead, for example to add event indicators:

```swift
@State private var selection = Date()
let interval = DateInterval(start: .now, duration: 60 * 60 * 24 * 90)

CalendarLayout(interval: interval, selection: $selection) {
    Section("Events") {
        Row("Meeting")
    }
} day: { date in
    VStack(spacing: .xxxSmall) {
        DefaultCalendarDayView(date: date, selection: $selection)

        Circle()
            .fill(Color.accent)
            .frame(width: 4, height: 4)
    }
}
```

## Topics

### Related layouts

- ``Layout``

### Day views

- ``DefaultCalendarDayView``

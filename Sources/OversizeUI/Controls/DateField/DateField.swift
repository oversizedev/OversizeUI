//
// Copyright © 2023 Alexander Romanov
// DateField.swift, created on 26.02.2023
//

import SwiftUI

#if os(iOS)
@available(iOS 17.0, *)
@available(macOS, unavailable)
@available(watchOS, unavailable)
@available(tvOS, unavailable)
public struct DateField: View {
    @Environment(\.fieldLabelPosition) private var fieldPlaceholderPosition: FieldLabelPosition
    @Binding private var selection: Date
    @Binding private var optionalSelection: Date?
    private let label: String
    private let message: FieldMessage?
    @State private var showModal = false

    let isOptionalSelection: Bool

    public init(
        _ label: String? = nil,
        selection: Binding<Date>,
        message: FieldMessage? = nil
    ) {
        self.label = label ?? Strings.date
        self.message = message
        _selection = selection
        _optionalSelection = .constant(nil)
        isOptionalSelection = false
    }

    public init(
        _ label: String? = nil,
        selection: Binding<Date?>,
        message: FieldMessage? = nil
    ) {
        self.label = label ?? Strings.date
        self.message = message
        _selection = .constant(Date())
        _optionalSelection = selection
        isOptionalSelection = true
    }

    public var body: some View {
        FieldContainer(fieldPlaceholderPosition == .adjacent ? label : nil, message: message) {
            Button {
                showModal.toggle()
            } label: {
                FieldButtonLabel(label, hasValue: date != nil) {
                    Text(date?.formatted(date: .long, time: .shortened) ?? "")
                } accessory: {
                    Image.Base.Calendar.fill.icon()
                }
            }
            .buttonStyle(.field)
        }
        .sheet(isPresented: $showModal) {
            Group {
                if isOptionalSelection {
                    DatePickerSheet(title: label, selection: $optionalSelection)
                } else {
                    DatePickerSheet(title: label, selection: $selection)
                }
            }
            .presentationDetents([.height(540)])
            .presentationDragIndicator(.hidden)
            .scrollDisabled(true)
        }
    }

    private var date: Date? {
        isOptionalSelection ? optionalSelection : selection
    }
}

// MARK: - Previews

@available(iOS 17.0, *)
@available(macOS, unavailable)
@available(watchOS, unavailable)
@available(tvOS, unavailable)
private struct DateFieldPreview: View {
    @State private var date: Date = .init()
    @State private var optionalDate: Date?

    var body: some View {
        VStack(spacing: .medium) {
            DateField("Date", selection: $date)

            DateField("Optional date", selection: $optionalDate)
        }
        .padding()
    }
}

@available(iOS 17.0, *)
@available(macOS, unavailable)
@available(watchOS, unavailable)
@available(tvOS, unavailable)
#Preview {
    DateFieldPreview()
}

#endif

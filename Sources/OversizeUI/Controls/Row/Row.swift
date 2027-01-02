//
// Copyright © 2021 Alexander Romanov
// Row.swift, created on 14.06.2020
//

import SwiftUI

public enum RowClearIconStyle {
    case `default`, onSurface
}

public struct Row<LeadingLabel: View, TrailingLabel: View>: View {
    @Environment(\.rowContentMargins) var controlMargins: SwiftUI.EdgeInsets
    @Environment(\.multilineTextAlignment) var multilineTextAlignment
    @Environment(\.isPremium) var premiumStatus
    @Environment(\.isLoading) var isLoading
    @Environment(\.isNavigatable) private var isNavigatable

    private let title: String
    private let subtitle: String?

    private let leadingLabel: LeadingLabel?
    private let trailingLabel: TrailingLabel?

    private let action: (() -> Void)?

    private var isPremiumOption = false

    private var clearButtonStyle: RowClearIconStyle = .default
    private var clearAction: (() -> Void)?

    private var leadingSpace: CGFloat = .small

    private var textColor: Color?

    public init(
        _ title: String,
        subtitle: String? = nil,
        action: (() -> Void)? = nil,
        @ViewBuilder leading: () -> LeadingLabel,
        @ViewBuilder trailing: () -> TrailingLabel
    ) {
        self.init(
            title: title,
            subtitle: subtitle,
            action: action,
            leadingLabel: leading(),
            trailingLabel: trailing()
        )
    }

    private init(
        title: String,
        subtitle: String?,
        action: (() -> Void)?,
        leadingLabel: LeadingLabel?,
        trailingLabel: TrailingLabel?
    ) {
        self.title = title
        self.subtitle = subtitle
        self.action = action
        self.leadingLabel = leadingLabel
        self.trailingLabel = trailingLabel
    }

    public var body: some View {
        if action != nil {
            Button {
                if isPremiumOption == false || (isPremiumOption && premiumStatus) {
                    action?()
                }
            } label: {
                content
            }
            .buttonStyle(.row)
        } else {
            content
        }
    }

    private var content: some View {
        HStack(spacing: .zero) {
            if let leadingLabel {
                RowLeadingView(leadingLabel, hasSubtitle: subtitle != nil)
                    .padding(.trailing, leadingSpace)
            }

            text

            premiumLabel

            if isLoading {
                ProgressView()
                    .padding(.leading, .xxSmall)
                    #if os(macOS)
                    .controlSize(.small)
                    #endif
            }

            clearButton

            trailingLabel
                .padding(.leading, .xxSmall)

            if isNavigatable {
                Icon(Image.Base.chevronRight)
                    .iconColor(Color.onSurfaceTertiary)
            }
        }
        .padding(controlMargins)
    }

    private var text: some View {
        VStack(alignment: textAlignment, spacing: .zero) {
            Text(title)
                .headline(.medium)
                .foregroundColor(titleTextColor)
                .frame(maxWidth: .infinity, alignment: alignment)

            if let subtitle, !subtitle.isEmpty {
                Text(subtitle)
                    .subheadline()
                    .foregroundColor(subtitleTextColor)
                    .frame(maxWidth: .infinity, alignment: alignment)
            }
        }
        .multilineTextAlignment(multilineTextAlignment)
    }

    @ViewBuilder
    private var clearButton: some View {
        if clearAction != nil {
            Button {
                clearAction?()
            } label: {
                ZStack {
                    Image.Base.Close.mini.icon(.onSurfaceTertiary)
                        .background(
                            RoundedRectangle(cornerRadius: .small, style: .continuous)
                                .fillSurfaceSecondary()
                                .opacity(clearButtonStyle == .onSurface ? 1 : 0)
                        )
                }
            }
            .accessibilityLabel(Strings.clear)
            #if os(macOS)
            .buttonStyle(.plain)
            #endif
        }
    }

    @ViewBuilder
    private var premiumLabel: some View {
        if isPremiumOption, premiumStatus == false {
            PremiumLabel(size: .small)
                .padding(.leading, .small)
        }
    }

    private var titleTextColor: Color {
        if let textColor {
            textColor
        } else {
            Color.onSurfacePrimary
        }
    }

    private var subtitleTextColor: Color {
        if let textColor {
            textColor
        } else {
            Color.onSurfaceSecondary
        }
    }

    private var textAlignment: HorizontalAlignment {
        switch multilineTextAlignment {
        case .leading:
            .leading
        case .center:
            .center
        case .trailing:
            .trailing
        }
    }

    private var alignment: Alignment {
        switch multilineTextAlignment {
        case .leading:
            .leading
        case .center:
            .center
        case .trailing:
            .trailing
        }
    }
}

// MARK: - Modificators

public extension Row {
    func premium(_ premium: Bool = true) -> Row {
        var control = self
        control.isPremiumOption = premium
        return control
    }

    @available(*, deprecated, message: "Has no effect. Use iconOnSurface(_:surfaceColor:) on the leading icon")
    func rowIconBackgroundColor(_: Color?) -> Row {
        self
    }

    func rowClearButton(style: RowClearIconStyle = .default, action: (() -> Void)?) -> Row {
        var control = self
        control.clearButtonStyle = style
        control.clearAction = action
        return control
    }

    func leadingContentMargin(_ margin: CGFloat = .small) -> Row {
        var control = self
        control.leadingSpace = margin
        return control
    }

    func rowTextColor(_ color: Color?) -> Row {
        var control = self
        control.textColor = color
        return control
    }
}

public extension View {
    func rowOnSurface(_ elevation: Elevation = .z0, backgroundColor: Color? = nil) -> some View {
        Surface {
            self.rowContentMargins(.zero)
        }
        .surfaceBackgroundColor(backgroundColor)
        .surfaceElevation(elevation)
    }
}

// MARK: - Inits

public extension Row where LeadingLabel == EmptyView, TrailingLabel == EmptyView {
    init(
        _ title: String,
        subtitle: String? = nil,
        action: (() -> Void)? = nil
    ) {
        self.init(title: title, subtitle: subtitle, action: action, leadingLabel: nil, trailingLabel: nil)
    }
}

public extension Row where TrailingLabel == EmptyView {
    init(
        _ title: String,
        subtitle: String? = nil,
        action: (() -> Void)? = nil,
        @ViewBuilder leading: () -> LeadingLabel
    ) {
        self.init(title: title, subtitle: subtitle, action: action, leadingLabel: leading(), trailingLabel: nil)
    }

    init(
        _ title: String,
        subtitle: String? = nil,
        @ViewBuilder leading: () -> LeadingLabel
    ) {
        self.init(title: title, subtitle: subtitle, action: nil, leadingLabel: leading(), trailingLabel: nil)
    }
}

public extension Row where LeadingLabel == EmptyView {
    init(
        _ title: String,
        subtitle: String? = nil,
        action: (() -> Void)? = nil,
        @ViewBuilder trailing: () -> TrailingLabel
    ) {
        self.init(title: title, subtitle: subtitle, action: action, leadingLabel: nil, trailingLabel: trailing())
    }
}

// MARK: - Preview

// swiftlint:disable all
#Preview {
    VStack(spacing: .medium) {
        Row("Title")

        Row("Title", subtitle: "Subtitle")

        Row("Title", subtitle: "Subtitle") {
            Image.Base.calendar.icon()
        }

        Radio(isOn: true, label: {
            Row("Title", subtitle: "Subtitle") {
                Image.Base.calendar.icon()
            }
        })

        Checkbox(isOn: .constant(true), label: {
            Row("Title", subtitle: "Subtitle") {
                Image.Base.calendar.icon()
            }
            .rowOnSurface()
        })

        Row("Title", subtitle: "Red")
            .premium()
    }
}

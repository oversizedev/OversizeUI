//
// Copyright © 2021 Alexander Romanov
// PremiumLabel.swift, created on 06.12.2021
//

import SwiftUI

public enum PremiumLabelSize {
    case small, medium
}

public struct PremiumLabel: View {
    @ScaledMetric(relativeTo: .body) private var textScale: CGFloat = 1

    private let image: Image?
    private let text: String
    private let size: PremiumLabelSize
    private var isMonochrome = false

    public init(text: String? = nil, size: PremiumLabelSize = .medium) {
        self.text = text ?? Strings.pro
        self.size = size
        image = nil
    }

    public init(image: Image, text: String? = nil, size: PremiumLabelSize = .medium) {
        self.text = text ?? Strings.pro
        self.size = size
        self.image = image
    }

    public var body: some View {
        HStack {
            HStack(alignment: .center, spacing: .xxSmall) {
                if let image {
                    image
                        .renderingMode(.template)
                        .foregroundColor(isMonochrome ? Color(red: 0.718, green: 0.325, blue: 0.459) : .onPrimary)
                }
                Text(text)
                    .font(.system(size: fontSize * textScale, weight: .heavy))
                    .foregroundColor(isMonochrome ? Color(red: 0.718, green: 0.325, blue: 0.459) : .onPrimary)
            }
            .padding(.leading, leadingPadding)
            .padding(.trailing, trailingPadding)
            .padding(.vertical, verticalPadding)
        }
        .background {
            Group {
                if isMonochrome {
                    RoundedRectangle(cornerRadius: radius, style: .continuous)
                        .fill(Color.onPrimary)
                } else {
                    RoundedRectangle(cornerRadius: radius, style: .continuous)
                        .fill(LinearGradient(
                            gradient: Gradient(colors: [
                                Color(red: 0.918, green: 0.671, blue: 0.267),
                                Color(red: 0.824, green: 0.29, blue: 0.267),
                                Color(red: 0.612, green: 0.357, blue: 0.635),
                                Color(red: 0.294, green: 0.357, blue: 0.58),
                            ]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ))
                }
            }
        }
    }

    var fontSize: CGFloat {
        switch size {
        case .small:
            12
        case .medium:
            20
        }
    }

    var leadingPadding: Space {
        switch size {
        case .small:
            .xxSmall
        case .medium:
            Space.xSmall
        }
    }

    var trailingPadding: Space {
        switch size {
        case .small:
            image == .none ? .xxSmall : .xSmall
        case .medium:
            image == .none ? .xSmall : .small
        }
    }

    var verticalPadding: Space {
        switch size {
        case .small:
            Space.xxxSmall
        case .medium:
            .xxSmall
        }
    }

    var radius: CGFloat {
        switch size {
        case .small:
            .xxSmall
        case .medium:
            .xSmall
        }
    }

    public func monochrome(_ isMonochrome: Bool = true) -> PremiumLabel {
        var control = self
        control.isMonochrome = isMonochrome
        return control
    }
}

// MARK: - Deprecated

@available(*, deprecated, renamed: "PremiumLabelSize")
public typealias PrmiumLabelSize = PremiumLabelSize

@available(*, deprecated, renamed: "monochrome(_:)")
public extension PremiumLabel {
    func monochrom(isMonohrom: Bool = true) -> PremiumLabel {
        monochrome(isMonohrom)
    }
}

#Preview {
    VStack {
        PremiumLabel(size: .small)
        PremiumLabel()
    }
}

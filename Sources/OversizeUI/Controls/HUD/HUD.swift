//
// Copyright © 2023 Alexander Romanov
// HUD.swift, created on 22.05.2023
//

import SwiftUI

public struct HUD<Title: View, Icon: View>: View {
    private let content: HUDContent<Title, Icon>
    private let isAutoHide: Bool

    @Binding private var isPresented: Bool

    // MARK: Initializers

    public init(
        autoHide: Bool = true,
        isPresented: Binding<Bool>,
        @ViewBuilder title: () -> Title,
        @ViewBuilder icon: () -> Icon
    ) {
        _isPresented = isPresented
        content = HUDContent(title: title(), icon: icon())
        isAutoHide = autoHide
    }

    public var body: some View {
        ZStack {
            if isPresented {
                content
                    .padding(.small)
                    .transition(.offset(y: hiddenOffset).combined(with: .opacity))
            }
        }
        .animation(.default, value: isPresented)
        .task(id: isPresented) {
            await hideAfterDelay()
        }
    }

    private var hiddenOffset: CGFloat {
        #if os(macOS)
        200
        #else
        -200
        #endif
    }

    private func hideAfterDelay() async {
        guard isPresented, isAutoHide else { return }
        do {
            try await Task.sleep(for: .seconds(5))
        } catch {
            return
        }
        isPresented = false
    }
}

public extension HUD where Title == EmptyView, Icon == EmptyView {
    init(
        _ text: String,
        autoHide: Bool = true,
        isPresented: Binding<Bool>
    ) {
        _isPresented = isPresented
        content = HUDContent(text)
        isAutoHide = autoHide
    }
}

public extension HUD where Title == EmptyView {
    init(
        _ text: String,
        autoHide: Bool = true,
        isPresented: Binding<Bool>,
        @ViewBuilder icon: () -> Icon
    ) {
        _isPresented = isPresented
        content = HUDContent(text, icon: icon())
        isAutoHide = autoHide
    }
}

public extension HUD where Icon == EmptyView {
    init(
        autoHide: Bool = true,
        isPresented: Binding<Bool>,
        @ViewBuilder title: () -> Title
    ) {
        _isPresented = isPresented
        content = HUDContent(title: title())
        isAutoHide = autoHide
    }
}

#if os(macOS)
@MainActor
public extension View {
    func hud(_ text: String, autoHide: Bool = true, isPresented: Binding<Bool>) -> some View {
        overlay(alignment: .bottomTrailing) {
            HUD(text, autoHide: autoHide, isPresented: isPresented)
        }
    }

    func hud(_ text: String, isPresented: Binding<Bool>, @ViewBuilder icon: () -> some View) -> some View {
        overlay(alignment: .bottomTrailing) {
            HUD(text, isPresented: isPresented, icon: icon)
        }
    }

    func hud(isPresented: Binding<Bool>, @ViewBuilder title: () -> some View) -> some View {
        overlay(alignment: .bottomTrailing) {
            HUD(isPresented: isPresented, title: title)
        }
    }

    func hud(isPresented: Binding<Bool>, @ViewBuilder title: () -> some View, @ViewBuilder icon: () -> some View) -> some View {
        overlay(alignment: .bottomTrailing) {
            HUD(isPresented: isPresented, title: title, icon: icon)
        }
    }

    func hudLoader(_ text: String? = nil, isPresented: Binding<Bool>) -> some View {
        overlay(alignment: .bottomTrailing) {
            HUD(text ?? Strings.loading, autoHide: false, isPresented: isPresented) {
                ProgressView()
            }
        }
    }
}
#else
public extension View {
    func hud(_ text: String, autoHide: Bool = true, isPresented: Binding<Bool>) -> some View {
        overlay(alignment: .top) {
            HUD(text, autoHide: autoHide, isPresented: isPresented)
        }
    }

    func hud(_ text: String, isPresented: Binding<Bool>, @ViewBuilder icon: () -> some View) -> some View {
        overlay(alignment: .top) {
            HUD(text, isPresented: isPresented, icon: icon)
        }
    }

    func hud(isPresented: Binding<Bool>, @ViewBuilder title: () -> some View) -> some View {
        overlay(alignment: .top) {
            HUD(isPresented: isPresented, title: title)
        }
    }

    func hud(isPresented: Binding<Bool>, @ViewBuilder title: () -> some View, @ViewBuilder icon: () -> some View) -> some View {
        overlay(alignment: .top) {
            HUD(isPresented: isPresented, title: title, icon: icon)
        }
    }

    func hudLoader(_ text: String? = nil, isPresented: Binding<Bool>) -> some View {
        overlay(alignment: .top) {
            HUD(text ?? Strings.loading, autoHide: false, isPresented: isPresented) {
                ProgressView()
            }
        }
    }
}
#endif

// MARK: - Previews

private struct HUDPreview: View {
    @State private var isPresented = true

    var body: some View {
        HUD("Copied", autoHide: false, isPresented: $isPresented) {
            Icon(Image.Base.check)
        }
    }
}

#Preview {
    HUDPreview()
}

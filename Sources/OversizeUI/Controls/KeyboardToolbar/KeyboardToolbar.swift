//
// Copyright © 2021 Alexander Romanov
// KeyboardToolbar.swift, created on 25.07.2023
//

import SwiftUI

public struct KeyboardToolbar<A: View>: View {
    private let actions: Group<A>?
    private let doneAction: (() -> Void)?

    public init(
        @ViewBuilder actions: @escaping () -> A,
        doneAction: (() -> Void)? = nil
    ) {
        self.actions = Group { actions() }
        self.doneAction = doneAction
    }

    public var body: some View {
        HStack(spacing: .xSmall) {
            if actions != nil {
                HStack(spacing: .xxxSmall) {
                    actions
                        .buttonStyle(.quaternary)
                        .controlBorderShape(.capsule)
                        #if !os(tvOS)
                        .controlSize(.mini)
                        #endif
                }
            }

            Spacer()

            if doneAction != nil {
                Button {
                    doneAction?()
                } label: {
                    Text(Strings.done)
                }
                .buttonStyle(.quaternary)
                .controlBorderShape(.capsule)
                .accent()
                #if !os(tvOS)
                .controlSize(.mini)
                #endif
            }
        }
        .padding(.horizontal, .small)
        .padding(.vertical, .xxSmall)
        .modifier(KeyboardToolbarSurface())
    }
}

private struct KeyboardToolbarSurface: ViewModifier {
    func body(content: Content) -> some View {
        #if os(iOS)
        if #available(iOS 26.0, *) {
            content
        } else {
            surface(content)
        }
        #else
        surface(content)
        #endif
    }

    private func surface(_ content: Content) -> some View {
        content
            .background(Color.surfacePrimary.ignoresSafeArea(.keyboard))
            .shadowElevation(.z1)
    }
}

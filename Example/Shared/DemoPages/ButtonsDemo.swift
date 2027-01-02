//
// Copyright © 2021 Alexander Romanov
// ButtonsDemo.swift, created on 27.11.2022
//

import OversizeUI
import SwiftUI

struct ButtonsDemo: View {
    @State private var isLoading = false

    var body: some View {
        DemoScreen("Buttons") {
            DemoSectionView("Styles") {
                Button("Primary") {}
                    .buttonStyle(.primary)

                Button("Secondary") {}
                    .buttonStyle(.secondary)

                Button("Tertiary") {}
                    .buttonStyle(.tertiary)

                Button("Quaternary") {}
                    .buttonStyle(.quaternary)
            }

            DemoSectionView("Width") {
                Button("Fit") {}
                    .buttonStyle(.primary)
                    .buttonWidth(.fit)
                    .accessibilityIdentifier("fitButton")

                Button("Fill") {}
                    .buttonStyle(.primary)
                    .buttonWidth(.fill)
                    .controlSize(.small)
                    .accessibilityIdentifier("fillButton")
            }

            DemoSectionView("Icon and title") {
                Button {} label: {
                    Label {
                        Text("Search")
                    } icon: {
                        Icon(Image.Base.search)
                            .iconColor(.onPrimary)
                    }
                }
                .buttonStyle(.primary)
                .labelStyle(.button)
                .accent()
            }

            DemoSectionView("Accent") {
                Button("Accent primary") {}
                    .buttonStyle(.primary)
                    .accent()

                Button("Accent quaternary") {}
                    .buttonStyle(.quaternary)
                    .accent()
            }

            DemoSectionView("Roles") {
                Button(role: .cancel) {} label: {
                    Text("Cancel")
                }
                .buttonStyle(.primary)

                Button(role: .destructive) {} label: {
                    Text("Destructive")
                }
                .buttonStyle(.primary)
            }

            DemoSectionView("Loading and disabled") {
                Button("Load") {
                    isLoading = true
                }
                .buttonStyle(.primary)
                .loading(isLoading)
                .accessibilityIdentifier("loadingButton")

                Button("Disabled primary") {}
                    .buttonStyle(.primary)
                    .disabled(true)

                Button("Disabled tertiary") {}
                    .buttonStyle(.tertiary)
                    .disabled(true)
            }

            if #unavailable(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0) {
                DemoSectionView("Radius and elevation") {
                    Button("Extra large radius") {}
                        .buttonStyle(.primary)
                        .controlRadius(.xLarge)

                    Button("Elevated") {}
                        .buttonStyle(.secondary)
                        .elevation(.z2)
                }
            }

            #if os(iOS) || os(macOS) || os(watchOS)
            DemoSectionView("Control sizes") {
                Button("Large") {}
                    .buttonStyle(.secondary)
                    .controlSize(.large)

                Button("Small") {}
                    .buttonStyle(.secondary)
                    .controlSize(.small)

                Button("Mini") {}
                    .buttonStyle(.secondary)
                    .controlSize(.mini)
            }
            #endif
        }
    }
}

#Preview {
    NavigationStack {
        ButtonsDemo()
    }
}

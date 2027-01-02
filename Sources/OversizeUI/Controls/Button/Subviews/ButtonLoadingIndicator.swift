//
// Copyright © 2027 Alexander Romanov
// ButtonLoadingIndicator.swift, created on 02.01.2027
//

import SwiftUI

struct ButtonLoadingIndicator: View {
    #if os(macOS)
    @Environment(\.self) private var environment
    #endif

    let tint: Color

    var body: some View {
        ProgressView()
            .progressViewStyle(CircularProgressViewStyle(tint: tint))
        #if os(macOS)
            .environment(\.colorScheme, contrastingColorScheme)
        #endif
    }

    #if os(macOS)
    private var contrastingColorScheme: ColorScheme {
        let color = tint.resolve(in: environment)
        let luminance = 0.2126 * color.linearRed + 0.7152 * color.linearGreen + 0.0722 * color.linearBlue

        return if luminance > 0.5 {
            .dark
        } else if luminance < 0.1 {
            .light
        } else {
            environment.colorScheme
        }
    }
    #endif
}

#Preview {
    HStack(spacing: .small) {
        ButtonLoadingIndicator(tint: .white)
            .padding(.small)
            .background(Color.black)

        ButtonLoadingIndicator(tint: .black)
            .padding(.small)
            .background(Color.white)
    }
    .padding()
}

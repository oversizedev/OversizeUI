//
// Copyright © 2026 Alexander Romanov
// CachedAsyncImageDemo.swift, created on 06.09.2026
//

import OversizeUI
import SwiftUI

struct CachedAsyncImageDemo: View {
    private let url = URL(string: "https://avatars.githubusercontent.com/u/23033825")

    private let embeddedURL = URL(
        string: "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAgAAAAICAIAAABLbSncAAAAEUlEQVR42mPQqPiAFTEMLQkA4QJkASWdNX0AAAAASUVORK5CYII="
    )
    private let brokenURL = URL(string: "data:text/plain,broken")

    var body: some View {
        DemoScreen("CachedAsyncImage") {
            DemoSectionView("Cached async image") {
                CachedAsyncImage(url: url) { image in
                    image
                        .resizable()
                        .scaledToFill()
                } placeholder: {
                    ProgressView()
                }
                .frame(width: 120, height: 120)
                .clipShape(Circle())
                .accessibilityIdentifier("cachedImage")
            }

            DemoSectionView("Phases") {
                phaseImage(url: embeddedURL)
                    .accessibilityIdentifier("embeddedImage")

                phaseImage(url: brokenURL)
                    .accessibilityIdentifier("brokenImage")

                phaseImage(url: nil)
                    .accessibilityIdentifier("emptyImage")
            }
        }
    }

    private func phaseImage(url: URL?) -> some View {
        CachedAsyncImage(url: url) { phase in
            switch phase {
            case let .success(image):
                image
                    .resizable()
                    .frame(width: 48, height: 48)
                    .accessibilityLabel("Loaded")
            case .failure:
                Text("Failed")
            case .empty:
                Text("No image")
            @unknown default:
                EmptyView()
            }
        }
    }
}

#Preview {
    NavigationStack {
        CachedAsyncImageDemo()
    }
}

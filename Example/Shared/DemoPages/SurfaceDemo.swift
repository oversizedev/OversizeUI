//
// Copyright © 2021 Alexander Romanov
// SurfaceDemo.swift, created on 27.11.2022
//

import OversizeUI
import SwiftUI

struct SurfaceDemo: View {
    @State private var openCount = 0

    var body: some View {
        DemoScreen {
            DemoSectionView("Styles") {
                Surface {
                    Text("Primary")
                        .onSurfacePrimary()
                }

                Surface {
                    Text("Secondary")
                        .onSurfacePrimary()
                }
                .surfaceStyle(.secondary)
            }

            DemoSectionView("Title") {
                Surface("Storage", subtitle: "12 of 50 GB") {
                    Text("Content")
                } trailing: {
                    Text("24%")
                }
                .surfaceStyle(.secondary)
            }

            DemoSectionView("Action") {
                Surface("Opened \(openCount)", subtitle: "Tap anywhere", action: { openCount += 1 }) {
                    Text("Content")
                }
                .surfaceStyle(.secondary)
                .accessibilityIdentifier("actionSurface")
            }

            DemoSectionView("Nested") {
                Surface("Outer") {
                    Surface("Inner") {
                        Text("Keeps its own background")
                    }
                    .surfaceStyle(.primary)
                }
                .surfaceBackgroundColor(.surfaceTertiary)
                .surfaceBorderColor(.accent)
                .surfaceBorderWidth(2)
            }

            DemoSectionView("Rows") {
                Surface {
                    Row("Row", subtitle: "Row margins")
                }
                .surfaceContentRowMargins()
                .surfaceBorderColor()
            }

            DemoSectionView("Elevation") {
                Surface {
                    Text("z1")
                }
                .surfaceElevation(.z1)

                Surface {
                    Text("z2")
                }
                .surfaceElevation(.z2)

                Surface {
                    Text("z4")
                }
                .surfaceElevation(.z4)
            }

            DemoSectionView("Modifier") {
                Text("Applied with .surface()")
                    .surface()
                    .surfaceElevation(.z2)
            }

            DemoSectionView("Margins and radius") {
                Surface {
                    Text("No margins, no radius")
                }
                .surfaceRadius(.zero)
                .surfaceContentMargins(.zero)
            }
        }
    }
}

#Preview {
    NavigationStack {
        SurfaceDemo()
    }
}

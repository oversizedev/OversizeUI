//
// Copyright © 2021 Alexander Romanov
// ThemeSettings.swift, created on 11.09.2021
//

import SwiftUI

public enum ThemeSettingsNames: Sendable {
    public static let appearance = "Settings.Appearance"
    public static let accentColor = "Settings.AccentColor"
    public static let fontTitle = "Settings.FontTitle"
    public static let fontParagraph = "Settings.FontParagraph"
    public static let fontButton = "Settings.FontButton"
    public static let fontOverline = "Settings.FontOverline"
    public static let borderApp = "Settings.BorderApp"
    public static let borderButtons = "Settings.BorderButtons"
    public static let borderSurface = "Settings.BorderSurface"
    public static let borderTextFields = "Settings.BorderTextFields"
    public static let borderControls = "Settings.BorderControls"
    public static let borderSize = "Settings.BorderSize"
    public static let theme = "Settings.Theme"
    public static let radius = "Settings.Radius"
}

public struct ThemeSettings: Sendable, Equatable {
    public init() {}

    @ThemeValue(ThemeSettingsNames.appearance) public var appearance: Appearance = .system

    #if os(iOS)
    @ThemeValue(ThemeSettingsNames.accentColor) public var accentColor: Color = .blue
    #endif

    @ThemeValue(ThemeSettingsNames.fontTitle) public var fontTitle: FontDesignType = .default
    @ThemeValue(ThemeSettingsNames.fontParagraph) public var fontParagraph: FontDesignType = .default
    @ThemeValue(ThemeSettingsNames.fontButton) public var fontButton: FontDesignType = .default
    @ThemeValue(ThemeSettingsNames.fontOverline) public var fontOverline: FontDesignType = .default

    @ThemeValue(ThemeSettingsNames.borderApp) public var borderApp: Bool = false
    @ThemeValue(ThemeSettingsNames.borderButtons) public var borderButtons: Bool = false
    #if os(macOS)
    @ThemeValue(ThemeSettingsNames.borderSize) public var borderSize: Double = 1
    @ThemeValue(ThemeSettingsNames.borderTextFields) public var borderTextFields: Bool = true
    @ThemeValue(ThemeSettingsNames.borderSurface) public var borderSurface: Bool = true
    @ThemeValue(ThemeSettingsNames.radius) public var radius: Double = 4
    @ThemeValue(ThemeSettingsNames.borderControls) public var borderControls: Bool = true
    #else
    @ThemeValue(ThemeSettingsNames.borderSurface) public var borderSurface: Bool = false
    @ThemeValue(ThemeSettingsNames.borderTextFields) public var borderTextFields: Bool = false
    @ThemeValue(ThemeSettingsNames.borderSize) public var borderSize: Double = 0.5
    @ThemeValue(ThemeSettingsNames.radius) public var radius: Double = 8
    @ThemeValue(ThemeSettingsNames.borderControls) public var borderControls: Bool = false
    #endif

    @ThemeValue(ThemeSettingsNames.theme) public var theme: Int = 0

    public let themes: [Theme] = [
        Theme(id: 0, name: "Black", accentColor: .primary),
        Theme(id: 1, name: "Blue", accentColor: .accent),
    ]

    public static func == (_: ThemeSettings, _: ThemeSettings) -> Bool {
        true
    }
}

//
// Copyright © 2026 Alexander Romanov
// ThemeValue.swift, created on 31.12.2026
//

import Foundation
import Observation
import SwiftUI

final class ThemeObservation: Observable, Sendable {
    static let shared = ThemeObservation()

    private let registrar = ObservationRegistrar()

    private init() {}

    private subscript(revision _: String) -> Int {
        0
    }

    func access(_ key: String) {
        registrar.access(self, keyPath: \.[revision: key])
    }

    func mutate(_ key: String, _ mutation: () -> Void) {
        registrar.withMutation(of: self, keyPath: \.[revision: key], mutation)
    }
}

@propertyWrapper
public struct ThemeValue<Value: Sendable>: Sendable {
    private let key: String
    private let defaultValue: Value
    private let decode: @Sendable (Any) -> Value?
    private let encode: @Sendable (Value) -> Any

    public var wrappedValue: Value {
        get { read() }
        nonmutating set { write(newValue) }
    }

    public var projectedValue: Binding<Value> {
        Binding(
            get: { read() },
            set: { write($0) }
        )
    }

    private func read() -> Value {
        ThemeObservation.shared.access(key)
        return UserDefaults.standard.object(forKey: key).flatMap(decode) ?? defaultValue
    }

    private func write(_ value: Value) {
        ThemeObservation.shared.mutate(key) {
            UserDefaults.standard.set(encode(value), forKey: key)
        }
    }
}

extension ThemeValue {
    init(wrappedValue: Value, _ key: String) {
        self.key = key
        defaultValue = wrappedValue
        decode = { $0 as? Value }
        encode = { $0 }
    }

    init(wrappedValue: Value, _ key: String) where Value: RawRepresentable {
        self.key = key
        defaultValue = wrappedValue
        decode = { ($0 as? Value.RawValue).flatMap(Value.init(rawValue:)) }
        encode = { $0.rawValue }
    }
}

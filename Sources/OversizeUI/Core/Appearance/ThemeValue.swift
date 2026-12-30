//
// Copyright © 2026 Alexander Romanov
// ThemeValue.swift, created on 31.12.2026
//

import Foundation
import Observation
import SwiftUI
import Synchronization

final class ThemeObservation: Observable, Sendable {
    static let shared = ThemeObservation()

    private let registrar = ObservationRegistrar()

    private let storedValues = Mutex<[String: String]>([:])

    private init() {
        NotificationCenter.default.addObserver(
            forName: UserDefaults.didChangeNotification,
            object: UserDefaults.standard,
            queue: nil
        ) { [weak self] _ in
            self?.notifyAboutExternalChanges()
        }
    }

    private subscript(revision _: String) -> Int {
        0
    }

    func access(_ key: String) {
        registrar.access(self, keyPath: \.[revision: key])
        let value = Self.description(of: key)
        storedValues.withLock { values in
            if values[key] == nil {
                values[key] = value
            }
        }
    }

    func mutate(_ key: String, _ mutation: () -> Void) {
        registrar.withMutation(of: self, keyPath: \.[revision: key], mutation)
    }

    private func notifyAboutExternalChanges() {
        let keys = storedValues.withLock { Array($0.keys) }
        for key in keys {
            let value = Self.description(of: key)
            let isChanged = storedValues.withLock { values in
                guard values[key] != value else { return false }
                values[key] = value
                return true
            }
            if isChanged {
                mutate(key) {}
            }
        }
    }

    private static func description(of key: String) -> String {
        UserDefaults.standard.object(forKey: key).map { String(describing: $0) } ?? ""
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

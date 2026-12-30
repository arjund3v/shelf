// The Swift Programming Language
// https://docs.swift.org/swift-book
import AppKit

@main
@MainActor
struct Shelf {
    static let delegate = AppDelegate()

    static func main() {
        let app = NSApplication.shared
        app.setActivationPolicy(.accessory)
        app.delegate = delegate
        app.run()
    }
}

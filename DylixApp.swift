import SwiftUI

@main
struct DylixApp: App {
    var body: some Scene {
        WindowGroup {
            RootView().preferredColorScheme(.dark).tint(Theme.purple)
        }
    }
}

enum Theme {
    static let background = Color(red: 0.027, green: 0.027, blue: 0.043)
    static let card = Color(red: 0.071, green: 0.071, blue: 0.102)
    static let purple = Color(red: 0.545, green: 0.361, blue: 0.965)
    static let blue = Color(red: 0.231, green: 0.510, blue: 0.965)
}

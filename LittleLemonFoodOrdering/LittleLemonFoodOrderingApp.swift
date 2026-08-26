import SwiftUI

@main
struct LittleLemonFoodOrderingApp: App {
    @StateObject private var profile = ProfileStore()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(profile)
        }
    }
}

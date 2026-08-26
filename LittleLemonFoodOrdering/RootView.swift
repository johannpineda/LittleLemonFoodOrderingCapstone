import SwiftUI

struct RootView: View {
    @EnvironmentObject var profile: ProfileStore

    var body: some View {
        if profile.isOnboarded {
            HomeView()
        } else {
            OnboardingView()
        }
    }
}

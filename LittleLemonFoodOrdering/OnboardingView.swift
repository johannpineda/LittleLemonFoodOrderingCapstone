import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var profile: ProfileStore
    @State private var page = 0

    var body: some View {
        VStack(spacing: 24) {
            Spacer(minLength: 20)

            Text("Little Lemon")
                .font(.largeTitle.bold())
                .foregroundStyle(LemonTheme.darkGreen)
            Text("Mediterranean Kitchen")
                .foregroundStyle(.secondary)

            TabView(selection: $page) {
                welcomePage.tag(0)
                personalPage.tag(1)
                locationPage.tag(2)
            }
            .tabViewStyle(.page(indexDisplayMode: .always))

            HStack(spacing: 12) {
                if page > 0 {
                    Button("Back") { withAnimation { page -= 1 } }
                        .buttonStyle(.bordered)
                }

                Button(page == 2 ? "Get Started" : "Next") {
                    withAnimation {
                        if page < 2 {
                            page += 1
                        } else {
                            profile.completeOnboarding()
                        }
                    }
                }
                .buttonStyle(.borderedProminent)
                .tint(LemonTheme.darkGreen)
                .disabled(page == 1 && (profile.firstName.trimmingCharacters(in: .whitespaces).isEmpty || profile.email.trimmingCharacters(in: .whitespaces).isEmpty))
            }
            .padding(.bottom, 24)
        }
        .padding()
    }

    private var welcomePage: some View {
        VStack(spacing: 20) {
            Image(systemName: "leaf.circle.fill")
                .font(.system(size: 88))
                .foregroundStyle(LemonTheme.yellow, LemonTheme.darkGreen)
            Text("Welcome to Little Lemon")
                .font(.title.bold())
            Text("Fresh Mediterranean food, made with love.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
        }
        .padding()
    }

    private var personalPage: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Tell us about yourself")
                .font(.title2.bold())
            TextField("First name", text: $profile.firstName)
                .textFieldStyle(.roundedBorder)
            TextField("Last name", text: $profile.lastName)
                .textFieldStyle(.roundedBorder)
            TextField("Email", text: $profile.email)
                .textInputAutocapitalization(.never)
                .keyboardType(.emailAddress)
                .textFieldStyle(.roundedBorder)
            TextField("Phone", text: $profile.phone)
                .keyboardType(.phonePad)
                .textFieldStyle(.roundedBorder)
        }
        .padding()
    }

    private var locationPage: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Almost there!")
                .font(.title2.bold())
            Text("Where should we associate your profile?")
                .foregroundStyle(.secondary)
            TextField("Address", text: $profile.address)
                .textFieldStyle(.roundedBorder)
            Spacer()
        }
        .padding()
    }
}

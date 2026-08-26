import SwiftUI

struct ProfileView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var profile: ProfileStore

    var body: some View {
        Form {
            Section {
                HStack {
                    Spacer()
                    VStack(spacing: 8) {
                        Image(systemName: "person.crop.circle.fill")
                            .font(.system(size: 78))
                            .foregroundStyle(LemonTheme.darkGreen)
                        Text([profile.firstName, profile.lastName].filter { !$0.isEmpty }.joined(separator: " "))
                            .font(.headline)
                    }
                    Spacer()
                }
            }

            Section("Personal information") {
                TextField("First name", text: $profile.firstName)
                TextField("Last name", text: $profile.lastName)
                TextField("Email", text: $profile.email)
                    .textInputAutocapitalization(.never)
                    .keyboardType(.emailAddress)
                TextField("Phone", text: $profile.phone)
                    .keyboardType(.phonePad)
                TextField("Address", text: $profile.address)
            }

            Section {
                Button("Save Changes") {
                    profile.save()
                }
                .foregroundStyle(LemonTheme.darkGreen)

                Button("Log out", role: .destructive) {
                    profile.logout()
                    dismiss()
                }
            }
        }
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
    }
}

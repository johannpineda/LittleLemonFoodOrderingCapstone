import Foundation

final class ProfileStore: ObservableObject {
    @Published var firstName: String { didSet { save() } }
    @Published var lastName: String { didSet { save() } }
    @Published var email: String { didSet { save() } }
    @Published var phone: String { didSet { save() } }
    @Published var address: String { didSet { save() } }
    @Published var isOnboarded: Bool { didSet { save() } }

    private let defaults = UserDefaults.standard

    init() {
        firstName = defaults.string(forKey: "firstName") ?? ""
        lastName = defaults.string(forKey: "lastName") ?? ""
        email = defaults.string(forKey: "email") ?? ""
        phone = defaults.string(forKey: "phone") ?? ""
        address = defaults.string(forKey: "address") ?? ""
        isOnboarded = defaults.bool(forKey: "isOnboarded")
    }

    func save() {
        defaults.set(firstName, forKey: "firstName")
        defaults.set(lastName, forKey: "lastName")
        defaults.set(email, forKey: "email")
        defaults.set(phone, forKey: "phone")
        defaults.set(address, forKey: "address")
        defaults.set(isOnboarded, forKey: "isOnboarded")
    }

    func completeOnboarding() {
        isOnboarded = true
        save()
    }

    func logout() {
        firstName = ""
        lastName = ""
        email = ""
        phone = ""
        address = ""
        isOnboarded = false
        ["firstName","lastName","email","phone","address","isOnboarded"].forEach {
            defaults.removeObject(forKey: $0)
        }
    }
}

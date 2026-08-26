import SwiftUI

struct HomeView: View {
    @State private var searchText = ""
    @State private var selectedCategory: MenuCategory = .all
    @State private var selectedItem: MenuItem?
    @State private var showOrderAlert = false

    private var filteredItems: [MenuItem] {
        MenuItem.sampleMenu
            .filter { item in
                let categoryMatches = selectedCategory == .all || item.category == selectedCategory
                let searchMatches = searchText.isEmpty ||
                    item.name.localizedCaseInsensitiveContains(searchText) ||
                    item.description.localizedCaseInsensitiveContains(searchText)
                return categoryMatches && searchMatches
            }
            .sorted {
                $0.name.compare($1.name, options: [.caseInsensitive, .diacriticInsensitive]) == .orderedAscending
            }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    header
                    hero
                    menuBreakdown
                    menuList
                }
            }
            .background(Color(.systemBackground))
            .navigationBarHidden(true)
            .alert("Order Confirmed", isPresented: $showOrderAlert, presenting: selectedItem) { _ in
                Button("OK", role: .cancel) {}
            } message: { item in
                Text("You selected \(item.name).")
            }
        }
    }

    private var header: some View {
        HStack {
            Image(systemName: "leaf.fill")
                .foregroundStyle(LemonTheme.yellow)
            Text("Little Lemon")
                .font(.title3.bold())
                .foregroundStyle(LemonTheme.darkGreen)
            Spacer()
            NavigationLink {
                ProfileView()
            } label: {
                Image(systemName: "person.crop.circle.fill")
                    .font(.title2)
                    .foregroundStyle(LemonTheme.darkGreen)
                    .accessibilityLabel("Profile")
            }
        }
        .padding()
    }

    private var hero: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Little Lemon")
                .font(.largeTitle.bold())
                .foregroundStyle(LemonTheme.yellow)
            Text("Chicago")
                .font(.title2)
                .foregroundStyle(.white)
            Text("We are a family-owned Mediterranean restaurant focused on traditional recipes served with a modern twist.")
                .foregroundStyle(.white)
                .fixedSize(horizontal: false, vertical: true)

            HStack {
                Image(systemName: "magnifyingglass")
                TextField("Search menu...", text: $searchText)
                    .textInputAutocapitalization(.never)
            }
            .padding(12)
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .padding()
        .background(LemonTheme.darkGreen)
    }

    private var menuBreakdown: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("ORDER FOR DELIVERY!")
                .font(.headline)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack {
                    ForEach(MenuCategory.allCases) { category in
                        Button(category.rawValue) {
                            selectedCategory = category
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(selectedCategory == category ? LemonTheme.darkGreen : Color(.systemGray5))
                        .foregroundStyle(selectedCategory == category ? .white : LemonTheme.darkGreen)
                    }
                }
            }
        }
        .padding()
    }

    private var menuList: some View {
        LazyVStack(alignment: .leading, spacing: 0) {
            Text("Menu")
                .font(.title2.bold())
                .padding(.horizontal)
                .padding(.bottom, 8)

            ForEach(filteredItems) { item in
                Button {
                    selectedItem = item
                    showOrderAlert = true
                } label: {
                    HStack(alignment: .top, spacing: 14) {
                        VStack(alignment: .leading, spacing: 6) {
                            HStack {
                                Text(item.name)
                                    .font(.headline)
                                    .foregroundStyle(.primary)
                                Spacer()
                                Text(item.price, format: .currency(code: "USD"))
                                    .font(.subheadline.bold())
                                    .foregroundStyle(LemonTheme.darkGreen)
                            }
                            Text(item.description)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                                .multilineTextAlignment(.leading)
                            Text(item.category.rawValue)
                                .font(.caption)
                                .foregroundStyle(LemonTheme.darkGreen)
                        }
                        Spacer()
                        ZStack {
                            RoundedRectangle(cornerRadius: 10)
                                .fill(LemonTheme.light)
                                .frame(width: 76, height: 76)
                            Image(systemName: item.systemImage)
                                .font(.title)
                                .foregroundStyle(LemonTheme.darkGreen)
                        }
                    }
                    .padding()
                }
                .buttonStyle(.plain)

                Divider().padding(.horizontal)
            }
        }
        .padding(.bottom, 24)
    }
}

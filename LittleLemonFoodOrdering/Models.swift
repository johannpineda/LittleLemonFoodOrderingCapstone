import SwiftUI

enum MenuCategory: String, CaseIterable, Identifiable {
    case all = "All"
    case starters = "Starters"
    case mains = "Mains"
    case desserts = "Desserts"
    case drinks = "Drinks"

    var id: String { rawValue }
}

struct MenuItem: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let description: String
    let price: Double
    let category: MenuCategory
    let systemImage: String
}

extension MenuItem {
    static let sampleMenu: [MenuItem] = [
        .init(name: "Bruschetta", description: "Grilled bread with tomato, basil and olive oil.", price: 6.99, category: .starters, systemImage: "leaf.fill"),
        .init(name: "Falafel", description: "Chickpea fritters with tahini and fresh herbs.", price: 8.99, category: .starters, systemImage: "circle.grid.2x2.fill"),
        .init(name: "Greek Salad", description: "Crisp greens, feta, olives and cucumber.", price: 9.99, category: .starters, systemImage: "carrot.fill"),
        .init(name: "Grilled Salmon", description: "Salmon with lemon butter and seasonal greens.", price: 18.99, category: .mains, systemImage: "fish.fill"),
        .init(name: "Lemon Chicken", description: "Herb roasted chicken with lemon and vegetables.", price: 16.99, category: .mains, systemImage: "fork.knife"),
        .init(name: "Pasta Primavera", description: "Fresh vegetables, herbs and parmesan.", price: 14.99, category: .mains, systemImage: "takeoutbag.and.cup.and.straw.fill"),
        .init(name: "Baklava", description: "Layered pastry, pistachio and honey.", price: 7.49, category: .desserts, systemImage: "birthday.cake.fill"),
        .init(name: "Lemon Cake", description: "Soft citrus cake with lemon glaze.", price: 6.99, category: .desserts, systemImage: "birthday.cake.fill"),
        .init(name: "Fresh Lemonade", description: "House lemonade with mint.", price: 4.50, category: .drinks, systemImage: "cup.and.saucer.fill"),
        .init(name: "Mediterranean Iced Tea", description: "Black tea with citrus and herbs.", price: 4.00, category: .drinks, systemImage: "mug.fill")
    ]
}

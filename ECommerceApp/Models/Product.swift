import Foundation

struct Product: Identifiable, Codable, Hashable {
    let id = UUID()
    let name: String
    let description: String
    let price: Double
    let imageURL: String
    let category: ProductCategory
    let rating: Double
    let reviewCount: Int
    let isInStock: Bool
    let discountPercentage: Double?
    
    var discountedPrice: Double {
        if let discount = discountPercentage {
            return price * (1 - discount / 100)
        }
        return price
    }
    
    var formattedPrice: String {
        return String(format: "$%.2f", price)
    }
    
    var formattedDiscountedPrice: String {
        return String(format: "$%.2f", discountedPrice)
    }
}

enum ProductCategory: String, CaseIterable, Codable {
    case electronics = "Electronics"
    case clothing = "Clothing"
    case home = "Home & Garden"
    case sports = "Sports"
    case books = "Books"
    case beauty = "Beauty"
    case toys = "Toys"
    case automotive = "Automotive"
}


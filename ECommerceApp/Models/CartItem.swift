import Foundation

struct CartItem: Identifiable, Codable, Hashable {
    let id = UUID()
    let product: Product
    var quantity: Int
    
    var totalPrice: Double {
        return product.discountedPrice * Double(quantity)
    }
    
    var formattedTotalPrice: String {
        return String(format: "$%.2f", totalPrice)
    }
}


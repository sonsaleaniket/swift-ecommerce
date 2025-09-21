import Foundation

struct Order: Identifiable, Codable {
    let id = UUID()
    let orderNumber: String
    let items: [CartItem]
    let totalAmount: Double
    let orderDate: Date
    let status: OrderStatus
    let shippingAddress: Address
    let paymentMethod: PaymentMethod
    
    var formattedTotalAmount: String {
        return String(format: "$%.2f", totalAmount)
    }
    
    var itemCount: Int {
        return items.reduce(0) { $0 + $1.quantity }
    }
}

struct Address: Codable {
    let street: String
    let city: String
    let state: String
    let zipCode: String
    let country: String
    
    var fullAddress: String {
        return "\(street), \(city), \(state) \(zipCode), \(country)"
    }
}

enum OrderStatus: String, CaseIterable, Codable {
    case pending = "Pending"
    case processing = "Processing"
    case shipped = "Shipped"
    case delivered = "Delivered"
    case cancelled = "Cancelled"
}

enum PaymentMethod: String, CaseIterable, Codable {
    case creditCard = "Credit Card"
    case debitCard = "Debit Card"
    case paypal = "PayPal"
    case applePay = "Apple Pay"
    case bankTransfer = "Bank Transfer"
}


import Foundation

struct SampleData {
    static let currentUser = User(
        firstName: "John",
        lastName: "Doe",
        email: "john.doe@example.com",
        phoneNumber: "+1 (555) 123-4567",
        profileImageURL: nil,
        joinDate: Date().addingTimeInterval(-86400 * 30) // 30 days ago
    )
    
    static let products: [Product] = [
        Product(
            name: "iPhone 15 Pro",
            description: "The most advanced iPhone with titanium design and A17 Pro chip",
            price: 999.00,
            imageURL: "https://images.unsplash.com/photo-1592750475338-74b7b21085ab?w=400",
            category: .electronics,
            rating: 4.8,
            reviewCount: 1250,
            isInStock: true,
            discountPercentage: 5.0
        ),
        Product(
            name: "MacBook Air M2",
            description: "Supercharged by M2 chip with 13-inch Liquid Retina display",
            price: 1199.00,
            imageURL: "https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=400",
            category: .electronics,
            rating: 4.9,
            reviewCount: 890,
            isInStock: true,
            discountPercentage: nil
        ),
        Product(
            name: "Nike Air Max 270",
            description: "Comfortable running shoes with Max Air cushioning",
            price: 150.00,
            imageURL: "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=400",
            category: .sports,
            rating: 4.6,
            reviewCount: 320,
            isInStock: true,
            discountPercentage: 15.0
        ),
        Product(
            name: "Levi's 501 Jeans",
            description: "Classic straight-fit jeans in authentic blue denim",
            price: 89.50,
            imageURL: "https://images.unsplash.com/photo-1542272604-787c3835535d?w=400",
            category: .clothing,
            rating: 4.4,
            reviewCount: 156,
            isInStock: true,
            discountPercentage: 20.0
        ),
        Product(
            name: "Instant Pot Duo",
            description: "7-in-1 electric pressure cooker for quick and easy cooking",
            price: 99.95,
            imageURL: "https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=400",
            category: .home,
            rating: 4.7,
            reviewCount: 2100,
            isInStock: true,
            discountPercentage: nil
        ),
        Product(
            name: "The Great Gatsby",
            description: "Classic American novel by F. Scott Fitzgerald",
            price: 12.99,
            imageURL: "https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=400",
            category: .books,
            rating: 4.5,
            reviewCount: 890,
            isInStock: true,
            discountPercentage: 10.0
        ),
        Product(
            name: "Dyson V15 Detect",
            description: "Cordless vacuum with laser dust detection and powerful suction",
            price: 749.99,
            imageURL: "https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400",
            category: .home,
            rating: 4.8,
            reviewCount: 450,
            isInStock: false,
            discountPercentage: nil
        ),
        Product(
            name: "Sony WH-1000XM5",
            description: "Industry-leading noise canceling wireless headphones",
            price: 399.99,
            imageURL: "https://images.unsplash.com/photo-1583394838336-acd977736f90?w=400",
            category: .electronics,
            rating: 4.9,
            reviewCount: 1200,
            isInStock: true,
            discountPercentage: 12.0
        )
    ]
    
    static let sampleOrders: [Order] = [
        Order(
            orderNumber: "ORD-2024-001",
            items: [
                CartItem(product: products[0], quantity: 1),
                CartItem(product: products[2], quantity: 2)
            ],
            totalAmount: 1299.00,
            orderDate: Date().addingTimeInterval(-86400 * 5), // 5 days ago
            status: .delivered,
            shippingAddress: Address(
                street: "123 Main St",
                city: "New York",
                state: "NY",
                zipCode: "10001",
                country: "USA"
            ),
            paymentMethod: .creditCard
        ),
        Order(
            orderNumber: "ORD-2024-002",
            items: [
                CartItem(product: products[1], quantity: 1)
            ],
            totalAmount: 1199.00,
            orderDate: Date().addingTimeInterval(-86400 * 2), // 2 days ago
            status: .shipped,
            shippingAddress: Address(
                street: "123 Main St",
                city: "New York",
                state: "NY",
                zipCode: "10001",
                country: "USA"
            ),
            paymentMethod: .applePay
        )
    ]
}



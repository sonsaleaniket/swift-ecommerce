import Foundation

class ProductService {
    func fetchProducts() async throws -> [Product] {
        // Simulate network delay
        try await Task.sleep(nanoseconds: 1_000_000_000) // 1 second
        
        // Return sample data
        return SampleData.products
    }
    
    func fetchProduct(by id: UUID) async throws -> Product? {
        try await Task.sleep(nanoseconds: 500_000_000) // 0.5 seconds
        
        return SampleData.products.first { $0.id == id }
    }
    
    func searchProducts(query: String) async throws -> [Product] {
        try await Task.sleep(nanoseconds: 500_000_000)
        
        return SampleData.products.filter { product in
            product.name.localizedCaseInsensitiveContains(query) ||
            product.description.localizedCaseInsensitiveContains(query)
        }
    }
}



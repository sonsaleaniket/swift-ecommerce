import Foundation
import SwiftUI

@MainActor
class ProductViewModel: ObservableObject {
    @Published var products: [Product] = []
    @Published var filteredProducts: [Product] = []
    @Published var selectedCategory: ProductCategory? = nil
    @Published var searchText: String = ""
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    private let productService = ProductService()
    
    init() {
        loadProducts()
    }
    
    func loadProducts() {
        isLoading = true
        errorMessage = nil
        
        Task {
            do {
                let loadedProducts = try await productService.fetchProducts()
                await MainActor.run {
                    self.products = loadedProducts
                    self.filteredProducts = loadedProducts
                    self.isLoading = false
                }
            } catch {
                await MainActor.run {
                    self.errorMessage = error.localizedDescription
                    self.isLoading = false
                }
            }
        }
    }
    
    func filterProducts() {
        var filtered = products
        
        // Filter by category
        if let category = selectedCategory {
            filtered = filtered.filter { $0.category == category }
        }
        
        // Filter by search text
        if !searchText.isEmpty {
            filtered = filtered.filter { product in
                product.name.localizedCaseInsensitiveContains(searchText) ||
                product.description.localizedCaseInsensitiveContains(searchText) ||
                product.category.rawValue.localizedCaseInsensitiveContains(searchText)
            }
        }
        
        filteredProducts = filtered
    }
    
    func setCategory(_ category: ProductCategory?) {
        selectedCategory = category
        filterProducts()
    }
    
    func setSearchText(_ text: String) {
        searchText = text
        filterProducts()
    }
    
    func clearFilters() {
        selectedCategory = nil
        searchText = ""
        filterProducts()
    }
}


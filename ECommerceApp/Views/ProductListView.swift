import SwiftUI

struct ProductListView: View {
    @EnvironmentObject var productViewModel: ProductViewModel
    @EnvironmentObject var cartViewModel: CartViewModel
    @State private var searchText = ""
    @State private var sortOption: SortOption = .name
    
    enum SortOption: String, CaseIterable {
        case name = "Name"
        case priceLow = "Price: Low to High"
        case priceHigh = "Price: High to Low"
        case rating = "Rating"
    }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Search and Filter Bar
                VStack(spacing: 12) {
                    SearchBar(text: $searchText)
                        .onChange(of: searchText) { newValue in
                            productViewModel.setSearchText(newValue)
                        }
                    
                    HStack {
                        // Category Filter
                        Menu {
                            Button("All Categories") {
                                productViewModel.setCategory(nil)
                            }
                            
                            ForEach(ProductCategory.allCases, id: \.self) { category in
                                Button(category.rawValue) {
                                    productViewModel.setCategory(category)
                                }
                            }
                        } label: {
                            HStack {
                                Text(productViewModel.selectedCategory?.rawValue ?? "All Categories")
                                    .font(.subheadline)
                                Image(systemName: "chevron.down")
                                    .font(.caption)
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(Color(.systemGray6))
                            .cornerRadius(8)
                        }
                        
                        Spacer()
                        
                        // Sort Menu
                        Menu {
                            ForEach(SortOption.allCases, id: \.self) { option in
                                Button(option.rawValue) {
                                    sortOption = option
                                    sortProducts()
                                }
                            }
                        } label: {
                            HStack {
                                Text("Sort")
                                    .font(.subheadline)
                                Image(systemName: "arrow.up.arrow.down")
                                    .font(.caption)
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(Color(.systemGray6))
                            .cornerRadius(8)
                        }
                    }
                }
                .padding()
                .background(Color(.systemBackground))
                
                // Products Grid
                if productViewModel.isLoading {
                    Spacer()
                    ProgressView("Loading products...")
                    Spacer()
                } else if productViewModel.filteredProducts.isEmpty {
                    Spacer()
                    VStack(spacing: 16) {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 50))
                            .foregroundColor(.secondary)
                        Text("No products found")
                            .font(.title2)
                            .fontWeight(.medium)
                        Text("Try adjusting your search or filters")
                            .foregroundColor(.secondary)
                        Button("Clear Filters") {
                            productViewModel.clearFilters()
                            searchText = ""
                        }
                        .buttonStyle(.bordered)
                    }
                    Spacer()
                } else {
                    ScrollView {
                        LazyVGrid(columns: [
                            GridItem(.flexible()),
                            GridItem(.flexible())
                        ], spacing: 16) {
                            ForEach(sortedProducts) { product in
                                ProductCard(product: product)
                                    .environmentObject(cartViewModel)
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Products")
            .navigationBarTitleDisplayMode(.large)
        }
        .onAppear {
            if productViewModel.products.isEmpty {
                productViewModel.loadProducts()
            }
        }
    }
    
    private var sortedProducts: [Product] {
        let products = productViewModel.filteredProducts
        
        switch sortOption {
        case .name:
            return products.sorted { $0.name < $1.name }
        case .priceLow:
            return products.sorted { $0.discountedPrice < $1.discountedPrice }
        case .priceHigh:
            return products.sorted { $0.discountedPrice > $1.discountedPrice }
        case .rating:
            return products.sorted { $0.rating > $1.rating }
        }
    }
    
    private func sortProducts() {
        // The sorting is handled by the computed property
        // This function is here for future implementation if needed
    }
}

#Preview {
    ProductListView()
        .environmentObject(ProductViewModel())
        .environmentObject(CartViewModel())
}



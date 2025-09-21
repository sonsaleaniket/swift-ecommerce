import Foundation

class UserService {
    func getCurrentUser() async throws -> User {
        // Simulate network delay
        try await Task.sleep(nanoseconds: 1_000_000_000)
        
        // Return sample user data
        return SampleData.currentUser
    }
    
    func getUserOrders() async throws -> [Order] {
        try await Task.sleep(nanoseconds: 1_000_000_000)
        
        return SampleData.sampleOrders
    }
    
    func updateUserProfile(_ user: User) async throws {
        try await Task.sleep(nanoseconds: 1_000_000_000)
        
        // In a real app, you would make an API call here
        // For now, we'll just simulate success
    }
}



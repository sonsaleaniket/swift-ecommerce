import Foundation

struct User: Identifiable, Codable {
    let id = UUID()
    let firstName: String
    let lastName: String
    let email: String
    let phoneNumber: String?
    let profileImageURL: String?
    let joinDate: Date
    
    var fullName: String {
        return "\(firstName) \(lastName)"
    }
    
    var initials: String {
        let firstInitial = firstName.prefix(1).uppercased()
        let lastInitial = lastName.prefix(1).uppercased()
        return "\(firstInitial)\(lastInitial)"
    }
}


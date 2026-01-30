import Foundation

struct Address: Codable {
    let street: String
    let suite: String
    let city: String
    let zipcode: String
}

struct Contact: Codable {
    let id: Int
    let name: String
    let username: String
    let email: String
    let phone: String
    let website: String
    let address: Address
}

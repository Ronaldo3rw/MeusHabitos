import Foundation

struct SignUpResponse: Decodable {
    let name: String
    let email: String
    let document: String
    let phone: String
    let gender: Int
    let birthday: String
    let id: Int
    
    enum CodingKeys: String, CodingKey {
        case name
        case email
        case document
        case phone
        case gender
        case birthday
        case id
    }
}

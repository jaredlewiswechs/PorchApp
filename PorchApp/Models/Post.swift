import Foundation

struct Post: Identifiable, Codable {
    let id: UUID
    let authorID: UUID
    var content: String
    var postType: PostType
    var photoURL: URL?
    var reactions: [Reaction]
    var comments: [Comment]
    let createdAt: Date
    var wallOwnerID: UUID?

    enum PostType: String, Codable {
        case text
        case status
        case photo
        case milestone
    }

    static let maxCharacters = 500
}

struct Reaction: Identifiable, Codable {
    let id: UUID
    let userID: UUID
    let type: ReactionType
    let createdAt: Date

    enum ReactionType: String, Codable, CaseIterable {
        case wave = "👋"
        case heart = "❤️"
        case celebrate = "🎉"
        case support = "🤝"
        case laugh = "😄"

        var label: String {
            switch self {
            case .wave: "Wave"
            case .heart: "Heart"
            case .celebrate: "Celebrate"
            case .support: "Support"
            case .laugh: "Laugh"
            }
        }
    }
}

struct Comment: Identifiable, Codable {
    let id: UUID
    let authorID: UUID
    var content: String
    let createdAt: Date

    static let maxCharacters = 300
}

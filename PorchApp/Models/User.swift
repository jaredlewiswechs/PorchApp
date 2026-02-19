import Foundation

struct User: Identifiable, Codable, Hashable {
    let id: UUID
    var displayName: String
    var username: String
    var bio: String
    var avatarURL: URL?
    var joinedAt: Date
    var mood: Mood?

    enum Mood: String, Codable, CaseIterable, Hashable {
        case happy = "😊"
        case excited = "🤩"
        case chill = "😌"
        case grateful = "🙏"
        case creative = "🎨"
        case adventurous = "🌎"
        case cozy = "☕️"
        case celebrating = "🎉"
    }
}

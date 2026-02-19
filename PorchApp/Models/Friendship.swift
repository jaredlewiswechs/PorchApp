import Foundation

struct Friendship: Identifiable, Codable {
    let id: UUID
    let userID: UUID
    let friendID: UUID
    var status: Status
    let createdAt: Date

    enum Status: String, Codable {
        case pending
        case accepted
        case declined
    }
}

struct Wave: Identifiable, Codable {
    let id: UUID
    let fromUserID: UUID
    let toUserID: UUID
    let createdAt: Date
}

struct PorchNotification: Identifiable, Codable {
    let id: UUID
    let recipientID: UUID
    let type: NotificationType
    let actorID: UUID
    let referenceID: UUID?
    var isRead: Bool
    let createdAt: Date

    enum NotificationType: String, Codable {
        case friendRequest
        case friendAccepted
        case wave
        case reaction
        case comment
        case wallPost
    }
}

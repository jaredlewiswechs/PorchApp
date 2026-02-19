import Foundation
import Observation

// MARK: - Auth Service

@Observable
final class AuthService {
    var isLoading = false
    var error: String?

    func signIn(email: String, password: String) async -> User? {
        isLoading = true
        defer { isLoading = false }
        try? await Task.sleep(for: .seconds(1))
        return MockData.currentUser
    }

    func signUp(displayName: String, username: String, email: String, password: String) async -> User? {
        isLoading = true
        defer { isLoading = false }
        try? await Task.sleep(for: .seconds(1))
        return User(
            id: UUID(),
            displayName: displayName,
            username: username,
            bio: "",
            joinedAt: .now
        )
    }

    func signOut() {}
}

// MARK: - Post Service

@Observable
final class PostService {
    var isLoading = false

    func fetchFeed(for userID: UUID) async -> [Post] {
        isLoading = true
        defer { isLoading = false }
        try? await Task.sleep(for: .milliseconds(500))
        return MockData.posts.sorted { $0.createdAt > $1.createdAt }
    }

    func fetchWallPosts(for userID: UUID) async -> [Post] {
        try? await Task.sleep(for: .milliseconds(300))
        return MockData.posts
            .filter { $0.wallOwnerID == userID || ($0.authorID == userID && $0.wallOwnerID == nil) }
            .sorted { $0.createdAt > $1.createdAt }
    }

    func createPost(_ content: String, type: Post.PostType, wallOwnerID: UUID?, authorID: UUID) async -> Post? {
        guard content.count <= Post.maxCharacters else { return nil }
        try? await Task.sleep(for: .milliseconds(300))
        return Post(
            id: UUID(),
            authorID: authorID,
            content: content,
            postType: type,
            reactions: [],
            comments: [],
            createdAt: .now,
            wallOwnerID: wallOwnerID
        )
    }

    func addReaction(_ type: Reaction.ReactionType, to postID: UUID, by userID: UUID) async -> Reaction? {
        try? await Task.sleep(for: .milliseconds(200))
        return Reaction(id: UUID(), userID: userID, type: type, createdAt: .now)
    }

    func addComment(_ content: String, to postID: UUID, by userID: UUID) async -> Comment? {
        guard content.count <= Comment.maxCharacters else { return nil }
        try? await Task.sleep(for: .milliseconds(300))
        return Comment(id: UUID(), authorID: userID, content: content, createdAt: .now)
    }
}

// MARK: - Friend Service

@Observable
final class FriendService {
    var isLoading = false

    func fetchFriends(for userID: UUID) async -> [User] {
        isLoading = true
        defer { isLoading = false }
        try? await Task.sleep(for: .milliseconds(400))
        return MockData.friends
    }

    func fetchFriendRequests(for userID: UUID) async -> [Friendship] {
        try? await Task.sleep(for: .milliseconds(300))
        return MockData.friendRequests
    }

    func sendFriendRequest(from userID: UUID, to friendID: UUID) async -> Friendship? {
        try? await Task.sleep(for: .milliseconds(300))
        return Friendship(
            id: UUID(),
            userID: userID,
            friendID: friendID,
            status: .pending,
            createdAt: .now
        )
    }

    func acceptFriendRequest(_ friendshipID: UUID) async -> Bool {
        try? await Task.sleep(for: .milliseconds(200))
        return true
    }

    func declineFriendRequest(_ friendshipID: UUID) async -> Bool {
        try? await Task.sleep(for: .milliseconds(200))
        return true
    }

    func sendWave(from userID: UUID, to friendID: UUID) async -> Wave? {
        try? await Task.sleep(for: .milliseconds(200))
        return Wave(id: UUID(), fromUserID: userID, toUserID: friendID, createdAt: .now)
    }

    func searchUsers(query: String) async -> [User] {
        try? await Task.sleep(for: .milliseconds(400))
        return MockData.friends.filter {
            $0.displayName.localizedCaseInsensitiveContains(query) ||
            $0.username.localizedCaseInsensitiveContains(query)
        }
    }
}

// MARK: - Notification Service

@Observable
final class NotificationService {
    func fetchNotifications(for userID: UUID) async -> [PorchNotification] {
        try? await Task.sleep(for: .milliseconds(300))
        return MockData.notifications
    }

    func markAsRead(_ notificationID: UUID) async -> Bool {
        try? await Task.sleep(for: .milliseconds(100))
        return true
    }
}

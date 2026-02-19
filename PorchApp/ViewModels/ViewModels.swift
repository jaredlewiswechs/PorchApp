import SwiftUI
import Observation

// MARK: - Feed ViewModel

@Observable
final class FeedViewModel {
    var posts: [Post] = []
    var isLoading = false

    private let postService = PostService()

    func loadFeed(for userID: UUID) async {
        isLoading = true
        let fetched = await postService.fetchFeed(for: userID)
        posts = fetched
        isLoading = false
    }

    func addReaction(_ type: Reaction.ReactionType, to postIndex: Int, by userID: UUID) async {
        guard postIndex < posts.count else { return }
        posts[postIndex].reactions.removeAll { $0.userID == userID }
        if let reaction = await postService.addReaction(type, to: posts[postIndex].id, by: userID) {
            posts[postIndex].reactions.append(reaction)
        }
    }

    func addComment(_ content: String, to postIndex: Int, by userID: UUID) async {
        guard postIndex < posts.count else { return }
        if let comment = await postService.addComment(content, to: posts[postIndex].id, by: userID) {
            posts[postIndex].comments.append(comment)
        }
    }

    func createPost(_ content: String, type: Post.PostType, wallOwnerID: UUID?, authorID: UUID) async {
        if let post = await postService.createPost(content, type: type, wallOwnerID: wallOwnerID, authorID: authorID) {
            posts.insert(post, at: 0)
        }
    }
}

// MARK: - Profile ViewModel

@Observable
final class ProfileViewModel {
    var user: User?
    var wallPosts: [Post] = []
    var friendCount = 0
    var isLoading = false

    private let postService = PostService()
    private let friendService = FriendService()

    func loadProfile(for userID: UUID) async {
        isLoading = true
        user = MockData.user(for: userID)
        wallPosts = await postService.fetchWallPosts(for: userID)
        let friends = await friendService.fetchFriends(for: userID)
        friendCount = friends.count
        isLoading = false
    }
}

// MARK: - Friends ViewModel

@Observable
final class FriendsViewModel {
    var friends: [User] = []
    var friendRequests: [Friendship] = []
    var searchResults: [User] = []
    var searchQuery = ""
    var isLoading = false

    private let friendService = FriendService()

    func loadFriends(for userID: UUID) async {
        isLoading = true
        friends = await friendService.fetchFriends(for: userID)
        friendRequests = await friendService.fetchFriendRequests(for: userID)
        isLoading = false
    }

    func search() async {
        guard !searchQuery.isEmpty else {
            searchResults = []
            return
        }
        searchResults = await friendService.searchUsers(query: searchQuery)
    }

    func sendWave(from userID: UUID, to friendID: UUID) async {
        _ = await friendService.sendWave(from: userID, to: friendID)
    }

    func acceptRequest(_ friendshipID: UUID, for userID: UUID) async {
        if await friendService.acceptFriendRequest(friendshipID) {
            friendRequests.removeAll { $0.id == friendshipID }
            await loadFriends(for: userID)
        }
    }

    func declineRequest(_ friendshipID: UUID) async {
        if await friendService.declineFriendRequest(friendshipID) {
            friendRequests.removeAll { $0.id == friendshipID }
        }
    }

    func sendFriendRequest(from userID: UUID, to friendID: UUID) async {
        _ = await friendService.sendFriendRequest(from: userID, to: friendID)
    }
}

// MARK: - Notifications ViewModel

@Observable
final class NotificationsViewModel {
    var notifications: [PorchNotification] = []
    var isLoading = false

    var unreadCount: Int {
        notifications.filter { !$0.isRead }.count
    }

    private let notificationService = NotificationService()

    func loadNotifications(for userID: UUID) async {
        isLoading = true
        notifications = await notificationService.fetchNotifications(for: userID)
        isLoading = false
    }

    func markAsRead(_ notificationID: UUID) async {
        if await notificationService.markAsRead(notificationID) {
            if let index = notifications.firstIndex(where: { $0.id == notificationID }) {
                notifications[index].isRead = true
            }
        }
    }
}

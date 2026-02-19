import SwiftUI
import Observation

@Observable
final class AppState {
    var currentUser: User?
    var isOnboarding = true
    var selectedTab: AppTab = .feed

    var isAuthenticated: Bool { currentUser != nil }

    enum AppTab: Hashable {
        case feed
        case friends
        case compose
        case notifications
        case profile
    }

    // Content policy — enforced structurally, not by moderation
    static let maxPostLength = 500
    static let maxCommentLength = 300
    static let positiveReactionsOnly = true
    static let chronologicalFeedOnly = true
    static let noReposts = true
    static let noFollowerCounts = true
    static let noEngagementMetrics = true
}

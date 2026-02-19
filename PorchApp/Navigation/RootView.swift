import SwiftUI

struct RootView: View {
    @Bindable var appState: AppState
    @State private var notificationsVM = NotificationsViewModel()

    var body: some View {
        TabView(selection: $appState.selectedTab) {
            Tab("Feed", systemImage: "house.fill", value: .feed) {
                NavigationStack {
                    FeedView(appState: appState)
                }
            }

            Tab("Friends", systemImage: "person.2.fill", value: .friends) {
                NavigationStack {
                    FriendsView(appState: appState)
                }
            }

            Tab("Post", systemImage: "plus.circle.fill", value: .compose) {
                NavigationStack {
                    ComposeView(appState: appState)
                }
            }

            Tab("Notifications", systemImage: "bell.fill", value: .notifications) {
                NavigationStack {
                    NotificationsView(appState: appState)
                }
            }
            .badge(notificationsVM.unreadCount)

            Tab("Profile", systemImage: "person.fill", value: .profile) {
                NavigationStack {
                    ProfileView(appState: appState, userID: appState.currentUser?.id)
                }
            }
        }
        .tint(PorchColor.terracotta)
        .task {
            if let userID = appState.currentUser?.id {
                await notificationsVM.loadNotifications(for: userID)
            }
        }
    }
}

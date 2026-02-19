import SwiftUI

struct NotificationsView: View {
    let appState: AppState
    @State private var viewModel = NotificationsViewModel()

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 0) {
                if viewModel.isLoading {
                    ProgressView()
                        .padding(.top, PorchSpacing.xxl)
                } else if viewModel.notifications.isEmpty {
                    emptyState
                } else {
                    ForEach(viewModel.notifications) { notification in
                        notificationRow(notification)
                        Divider()
                            .padding(.leading, 60)
                    }
                }
            }
        }
        .background(PorchColor.cream)
        .navigationTitle("Notifications")
        .task {
            if let userID = appState.currentUser?.id {
                await viewModel.loadNotifications(for: userID)
            }
        }
    }

    private func notificationRow(_ notification: PorchNotification) -> some View {
        let actor = MockData.user(for: notification.actorID)
        return HStack(alignment: .top, spacing: PorchSpacing.md) {
            ZStack {
                Circle()
                    .fill(PorchColor.warm)
                    .frame(width: 44, height: 44)
                Text(actor?.displayName.prefix(1).uppercased() ?? "?")
                    .font(PorchTypography.headline)
                    .foregroundStyle(PorchColor.terracotta)
            }

            VStack(alignment: .leading, spacing: PorchSpacing.xs) {
                Text(notificationText(notification, actorName: actor?.displayName ?? "Someone"))
                    .font(PorchTypography.body)
                    .foregroundStyle(PorchColor.charcoal)
                Text(notification.createdAt.porchTimestamp)
                    .font(PorchTypography.caption)
                    .foregroundStyle(PorchColor.stone)
            }

            Spacer()

            if !notification.isRead {
                Circle()
                    .fill(PorchColor.terracotta)
                    .frame(width: 8, height: 8)
            }
        }
        .padding(.horizontal, PorchSpacing.lg)
        .padding(.vertical, PorchSpacing.md)
        .background(notification.isRead ? Color.clear : PorchColor.warm.opacity(0.3))
        .onTapGesture {
            Task {
                await viewModel.markAsRead(notification.id)
            }
        }
    }

    private func notificationText(_ notification: PorchNotification, actorName: String) -> AttributedString {
        let message: String
        switch notification.type {
        case .wave:
            message = "\(actorName) waved at you 👋"
        case .reaction:
            message = "\(actorName) reacted to your post"
        case .comment:
            message = "\(actorName) commented on your post"
        case .friendRequest:
            message = "\(actorName) sent you a friend request"
        case .friendAccepted:
            message = "\(actorName) accepted your friend request"
        case .wallPost:
            message = "\(actorName) posted on your wall"
        }
        var text = AttributedString(message)
        if let range = text.range(of: actorName) {
            text[range].font = PorchTypography.headline
        }
        return text
    }

    private var emptyState: some View {
        VStack(spacing: PorchSpacing.lg) {
            Image(systemName: "bell.slash")
                .font(.system(size: 48))
                .foregroundStyle(PorchColor.stone.opacity(0.5))
            Text("No notifications yet")
                .font(PorchTypography.title)
                .foregroundStyle(PorchColor.charcoal)
            Text("When friends interact with you, you'll see it here")
                .font(PorchTypography.body)
                .foregroundStyle(PorchColor.stone)
                .multilineTextAlignment(.center)
        }
        .padding(.top, 80)
    }
}

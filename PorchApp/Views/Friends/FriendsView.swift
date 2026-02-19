import SwiftUI

struct FriendsView: View {
    let appState: AppState
    @State private var viewModel = FriendsViewModel()
    @State private var searchText = ""

    var body: some View {
        ScrollView {
            VStack(spacing: PorchSpacing.lg) {
                if !viewModel.friendRequests.isEmpty {
                    friendRequestsSection
                    Divider().padding(.vertical, PorchSpacing.sm)
                }

                if !viewModel.searchResults.isEmpty {
                    searchResultsSection
                    Divider().padding(.vertical, PorchSpacing.sm)
                }

                friendsListSection
            }
            .padding(.top, PorchSpacing.md)
        }
        .background(PorchColor.cream)
        .navigationTitle("Friends")
        .searchable(text: $searchText, prompt: "Find friends")
        .onChange(of: searchText) {
            viewModel.searchQuery = searchText
            Task { await viewModel.search() }
        }
        .task {
            if let userID = appState.currentUser?.id {
                await viewModel.loadFriends(for: userID)
            }
        }
    }

    // MARK: - Sections

    private var friendRequestsSection: some View {
        VStack(alignment: .leading, spacing: PorchSpacing.md) {
            Text("Friend Requests")
                .font(PorchTypography.headline)
                .foregroundStyle(PorchColor.charcoal)
                .padding(.horizontal, PorchSpacing.lg)

            ForEach(viewModel.friendRequests) { request in
                friendRequestRow(request)
            }
        }
    }

    private var searchResultsSection: some View {
        VStack(alignment: .leading, spacing: PorchSpacing.md) {
            Text("Search Results")
                .font(PorchTypography.headline)
                .foregroundStyle(PorchColor.charcoal)
                .padding(.horizontal, PorchSpacing.lg)

            ForEach(viewModel.searchResults) { user in
                userRow(user, showAddButton: true)
            }
        }
    }

    private var friendsListSection: some View {
        VStack(alignment: .leading, spacing: PorchSpacing.md) {
            Text("Your Friends")
                .font(PorchTypography.headline)
                .foregroundStyle(PorchColor.charcoal)
                .padding(.horizontal, PorchSpacing.lg)

            if viewModel.isLoading {
                ProgressView()
                    .padding(.top, PorchSpacing.xxl)
            } else if viewModel.friends.isEmpty {
                emptyState
            } else {
                ForEach(viewModel.friends) { friend in
                    friendRow(friend)
                }
            }
        }
    }

    // MARK: - Rows

    private func friendRow(_ friend: User) -> some View {
        HStack(spacing: PorchSpacing.md) {
            avatar(for: friend)

            VStack(alignment: .leading, spacing: PorchSpacing.xs) {
                HStack(spacing: PorchSpacing.sm) {
                    Text(friend.displayName)
                        .font(PorchTypography.headline)
                        .foregroundStyle(PorchColor.charcoal)
                    if let mood = friend.mood {
                        Text(mood.rawValue)
                    }
                }
                Text("@\(friend.username)")
                    .font(PorchTypography.caption)
                    .foregroundStyle(PorchColor.stone)
            }

            Spacer()

            Button {
                Task {
                    await viewModel.sendWave(from: appState.currentUser?.id ?? UUID(), to: friend.id)
                }
            } label: {
                Text("👋")
                    .font(.title2)
                    .padding(PorchSpacing.sm)
                    .background(PorchColor.warm)
                    .clipShape(Circle())
            }
        }
        .padding(.horizontal, PorchSpacing.lg)
        .padding(.vertical, PorchSpacing.sm)
    }

    private func friendRequestRow(_ request: Friendship) -> some View {
        let requester = MockData.user(for: request.userID)
        return HStack(spacing: PorchSpacing.md) {
            avatar(for: requester)

            VStack(alignment: .leading, spacing: PorchSpacing.xs) {
                Text(requester?.displayName ?? "Unknown")
                    .font(PorchTypography.headline)
                    .foregroundStyle(PorchColor.charcoal)
                Text(request.createdAt.porchTimestamp)
                    .font(PorchTypography.caption)
                    .foregroundStyle(PorchColor.stone)
            }

            Spacer()

            HStack(spacing: PorchSpacing.sm) {
                Button("Accept") {
                    Task {
                        await viewModel.acceptRequest(request.id, for: appState.currentUser?.id ?? UUID())
                    }
                }
                .font(PorchTypography.caption)
                .foregroundStyle(.white)
                .padding(.horizontal, PorchSpacing.md)
                .padding(.vertical, PorchSpacing.sm)
                .background(PorchColor.sage)
                .clipShape(Capsule())

                Button("Decline") {
                    Task { await viewModel.declineRequest(request.id) }
                }
                .font(PorchTypography.caption)
                .foregroundStyle(PorchColor.stone)
                .padding(.horizontal, PorchSpacing.md)
                .padding(.vertical, PorchSpacing.sm)
                .background(PorchColor.warm)
                .clipShape(Capsule())
            }
        }
        .padding(.horizontal, PorchSpacing.lg)
        .padding(.vertical, PorchSpacing.sm)
    }

    private func userRow(_ user: User, showAddButton: Bool) -> some View {
        HStack(spacing: PorchSpacing.md) {
            avatar(for: user)

            VStack(alignment: .leading, spacing: PorchSpacing.xs) {
                Text(user.displayName)
                    .font(PorchTypography.headline)
                    .foregroundStyle(PorchColor.charcoal)
                Text("@\(user.username)")
                    .font(PorchTypography.caption)
                    .foregroundStyle(PorchColor.stone)
            }

            Spacer()

            if showAddButton {
                Button {
                    Task {
                        await viewModel.sendFriendRequest(from: appState.currentUser?.id ?? UUID(), to: user.id)
                    }
                } label: {
                    Image(systemName: "person.badge.plus")
                        .foregroundStyle(PorchColor.terracotta)
                }
            }
        }
        .padding(.horizontal, PorchSpacing.lg)
        .padding(.vertical, PorchSpacing.sm)
    }

    // MARK: - Helpers

    private func avatar(for user: User?) -> some View {
        ZStack {
            Circle()
                .fill(PorchColor.warm)
                .frame(width: 44, height: 44)
            Text(user?.displayName.prefix(1).uppercased() ?? "?")
                .font(PorchTypography.headline)
                .foregroundStyle(PorchColor.terracotta)
        }
    }

    private var emptyState: some View {
        VStack(spacing: PorchSpacing.lg) {
            Image(systemName: "person.2.slash")
                .font(.system(size: 48))
                .foregroundStyle(PorchColor.stone.opacity(0.5))
            Text("No friends yet")
                .font(PorchTypography.title)
                .foregroundStyle(PorchColor.charcoal)
            Text("Search for people you know and send them a friend request")
                .font(PorchTypography.body)
                .foregroundStyle(PorchColor.stone)
                .multilineTextAlignment(.center)
        }
        .padding(.top, 40)
        .padding(.horizontal, PorchSpacing.xxl)
    }
}

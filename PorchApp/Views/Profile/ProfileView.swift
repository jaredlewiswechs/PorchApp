import SwiftUI

struct ProfileView: View {
    let appState: AppState
    let userID: UUID?
    @State private var viewModel = ProfileViewModel()
    @State private var showSettings = false

    private var isOwnProfile: Bool {
        userID == appState.currentUser?.id
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                profileHeader

                Divider()
                    .padding(.vertical, PorchSpacing.md)

                LazyVStack(spacing: PorchSpacing.md) {
                    HStack {
                        Text("Wall")
                            .font(PorchTypography.title)
                            .foregroundStyle(PorchColor.charcoal)
                        Spacer()
                    }
                    .padding(.horizontal, PorchSpacing.lg)

                    if viewModel.wallPosts.isEmpty {
                        VStack(spacing: PorchSpacing.sm) {
                            Text("Nothing on the wall yet")
                                .font(PorchTypography.body)
                                .foregroundStyle(PorchColor.stone)
                        }
                        .padding(.top, PorchSpacing.xxl)
                    } else {
                        ForEach(viewModel.wallPosts) { post in
                            PostCard(
                                post: post,
                                currentUserID: appState.currentUser?.id ?? UUID(),
                                onReaction: { _ in },
                                onComment: { _ in }
                            )
                            .padding(.horizontal, PorchSpacing.lg)
                        }
                    }
                }
            }
        }
        .background(PorchColor.cream)
        .navigationTitle(viewModel.user?.displayName ?? "Profile")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            if isOwnProfile {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showSettings = true
                    } label: {
                        Image(systemName: "gearshape")
                            .foregroundStyle(PorchColor.charcoal)
                    }
                }
            }
        }
        .sheet(isPresented: $showSettings) {
            settingsSheet
        }
        .task {
            if let id = userID {
                await viewModel.loadProfile(for: id)
            }
        }
    }

    private var profileHeader: some View {
        VStack(spacing: PorchSpacing.lg) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [PorchColor.terracotta, PorchColor.sunlight],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 88, height: 88)
                Text(viewModel.user?.displayName.prefix(1).uppercased() ?? "?")
                    .font(.system(size: 36, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
            }

            VStack(spacing: PorchSpacing.xs) {
                HStack(spacing: PorchSpacing.sm) {
                    Text(viewModel.user?.displayName ?? "")
                        .font(PorchTypography.title)
                        .foregroundStyle(PorchColor.charcoal)
                    if let mood = viewModel.user?.mood {
                        Text(mood.rawValue)
                            .font(.title3)
                    }
                }
                Text("@\(viewModel.user?.username ?? "")")
                    .font(PorchTypography.body)
                    .foregroundStyle(PorchColor.stone)
            }

            if let bio = viewModel.user?.bio, !bio.isEmpty {
                Text(bio)
                    .font(PorchTypography.body)
                    .foregroundStyle(PorchColor.charcoal)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, PorchSpacing.xxl)
            }

            // No follower counts — just friends & join date
            HStack(spacing: PorchSpacing.xxl) {
                VStack(spacing: PorchSpacing.xs) {
                    Text("\(viewModel.friendCount)")
                        .font(PorchTypography.headline)
                        .foregroundStyle(PorchColor.charcoal)
                    Text("Friends")
                        .font(PorchTypography.caption)
                        .foregroundStyle(PorchColor.stone)
                }

                VStack(spacing: PorchSpacing.xs) {
                    Image(systemName: "calendar")
                        .foregroundStyle(PorchColor.charcoal)
                    Text(viewModel.user?.joinedAt.porchJoinDate ?? "")
                        .font(PorchTypography.caption)
                        .foregroundStyle(PorchColor.stone)
                }
            }
        }
        .padding(.vertical, PorchSpacing.xl)
    }

    private var settingsSheet: some View {
        NavigationStack {
            List {
                Section("Account") {
                    Label("Edit Profile", systemImage: "pencil")
                    Label("Privacy", systemImage: "lock.shield")
                }
                Section("About") {
                    Label("About Porch", systemImage: "house")
                    Label("Terms of Service", systemImage: "doc.text")
                }
                Section {
                    Button(role: .destructive) {
                        appState.currentUser = nil
                        appState.isOnboarding = true
                        showSettings = false
                    } label: {
                        Label("Sign Out", systemImage: "arrow.right.square")
                    }
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { showSettings = false }
                }
            }
        }
    }
}

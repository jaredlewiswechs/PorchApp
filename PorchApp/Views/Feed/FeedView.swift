import SwiftUI

struct FeedView: View {
    let appState: AppState
    @State private var viewModel = FeedViewModel()

    var body: some View {
        ScrollView {
            LazyVStack(spacing: PorchSpacing.md) {
                if viewModel.isLoading {
                    ProgressView()
                        .padding(.top, PorchSpacing.xxl)
                } else if viewModel.posts.isEmpty {
                    emptyState
                } else {
                    ForEach(Array(viewModel.posts.enumerated()), id: \.element.id) { index, post in
                        PostCard(
                            post: post,
                            currentUserID: appState.currentUser?.id ?? UUID(),
                            onReaction: { type in
                                Task {
                                    await viewModel.addReaction(type, to: index, by: appState.currentUser?.id ?? UUID())
                                }
                            },
                            onComment: { content in
                                Task {
                                    await viewModel.addComment(content, to: index, by: appState.currentUser?.id ?? UUID())
                                }
                            }
                        )
                    }

                    // Natural endpoint — no infinite scroll
                    VStack(spacing: PorchSpacing.sm) {
                        Image(systemName: "sun.horizon.fill")
                            .font(.title)
                            .foregroundStyle(PorchColor.sunlight)
                        Text("You're all caught up")
                            .font(PorchTypography.headline)
                            .foregroundStyle(PorchColor.stone)
                        Text("Enjoy the moment")
                            .font(PorchTypography.caption)
                            .foregroundStyle(PorchColor.stone.opacity(0.7))
                    }
                    .padding(.vertical, PorchSpacing.xxl)
                }
            }
            .padding(.horizontal, PorchSpacing.lg)
        }
        .background(PorchColor.cream)
        .navigationTitle("Porch")
        .refreshable {
            if let userID = appState.currentUser?.id {
                await viewModel.loadFeed(for: userID)
            }
        }
        .task {
            if let userID = appState.currentUser?.id {
                await viewModel.loadFeed(for: userID)
            }
        }
    }

    private var emptyState: some View {
        VStack(spacing: PorchSpacing.lg) {
            Image(systemName: "chair.lounge.fill")
                .font(.system(size: 48))
                .foregroundStyle(PorchColor.terracotta)
            Text("Your porch is quiet")
                .font(PorchTypography.title)
                .foregroundStyle(PorchColor.charcoal)
            Text("Add some friends to see their updates here")
                .font(PorchTypography.body)
                .foregroundStyle(PorchColor.stone)
                .multilineTextAlignment(.center)
        }
        .padding(.top, 80)
    }
}

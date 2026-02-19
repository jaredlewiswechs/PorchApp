import SwiftUI

struct PostCard: View {
    let post: Post
    let currentUserID: UUID
    var onReaction: (Reaction.ReactionType) -> Void
    var onComment: (String) -> Void

    @State private var showReactions = false
    @State private var showComments = false
    @State private var newComment = ""

    private var author: User? {
        MockData.user(for: post.authorID)
    }

    private var currentUserReaction: Reaction.ReactionType? {
        post.reactions.first { $0.userID == currentUserID }?.type
    }

    var body: some View {
        VStack(alignment: .leading, spacing: PorchSpacing.md) {
            header
            contentBody
            if post.postType == .photo { photoPlaceholder }
            if !post.reactions.isEmpty { reactionsSummary }
            actionBar
            if showReactions { reactionPicker }
            if showComments { commentsSection }
        }
        .padding(PorchSpacing.lg)
        .background(PorchColor.warm.opacity(0.5))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    // MARK: - Header

    private var header: some View {
        HStack(spacing: PorchSpacing.md) {
            ZStack {
                Circle()
                    .fill(PorchColor.warm)
                    .frame(width: 40, height: 40)
                Text(author?.displayName.prefix(1).uppercased() ?? "?")
                    .font(PorchTypography.headline)
                    .foregroundStyle(PorchColor.terracotta)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(author?.displayName ?? "Unknown")
                    .font(PorchTypography.headline)
                    .foregroundStyle(PorchColor.charcoal)
                Text(post.createdAt.porchTimestamp)
                    .font(PorchTypography.caption)
                    .foregroundStyle(PorchColor.stone)
            }

            Spacer()

            if post.postType == .status, let mood = author?.mood {
                Text(mood.rawValue)
                    .font(.title3)
            }
        }
    }

    // MARK: - Content

    private var contentBody: some View {
        Text(post.content)
            .font(PorchTypography.body)
            .foregroundStyle(PorchColor.charcoal)
            .lineSpacing(4)
    }

    private var photoPlaceholder: some View {
        RoundedRectangle(cornerRadius: 12)
            .fill(
                LinearGradient(
                    colors: [PorchColor.sage.opacity(0.3), PorchColor.sky.opacity(0.3)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .frame(height: 200)
            .overlay {
                Image(systemName: "photo.fill")
                    .font(.system(size: 32))
                    .foregroundStyle(PorchColor.stone.opacity(0.5))
            }
    }

    // MARK: - Reactions Summary

    private var reactionsSummary: some View {
        let grouped = Dictionary(grouping: post.reactions, by: { $0.type })
        let sorted = grouped.sorted { $0.value.count > $1.value.count }
        return HStack(spacing: PorchSpacing.xs) {
            ForEach(sorted.prefix(5), id: \.key) { type, reactions in
                HStack(spacing: 2) {
                    Text(type.rawValue)
                        .font(.caption)
                    Text("\(reactions.count)")
                        .font(PorchTypography.small)
                        .foregroundStyle(PorchColor.stone)
                }
            }
        }
    }

    // MARK: - Action Bar

    private var actionBar: some View {
        HStack(spacing: PorchSpacing.lg) {
            Button {
                showReactions.toggle()
            } label: {
                HStack(spacing: PorchSpacing.xs) {
                    Image(systemName: currentUserReaction != nil ? "heart.fill" : "heart")
                        .foregroundStyle(currentUserReaction != nil ? PorchColor.terracotta : PorchColor.stone)
                    Text("React")
                        .font(PorchTypography.caption)
                        .foregroundStyle(PorchColor.stone)
                }
            }

            Button {
                showComments.toggle()
            } label: {
                HStack(spacing: PorchSpacing.xs) {
                    Image(systemName: "bubble.left")
                        .foregroundStyle(PorchColor.stone)
                    Text("\(post.comments.count)")
                        .font(PorchTypography.caption)
                        .foregroundStyle(PorchColor.stone)
                }
            }

            Spacer()

            // No share button — by design
        }
    }

    // MARK: - Reaction Picker

    private var reactionPicker: some View {
        ReactionPicker(
            selectedReaction: currentUserReaction,
            onSelect: { type in
                onReaction(type)
                showReactions = false
            }
        )
    }

    // MARK: - Comments

    private var commentsSection: some View {
        VStack(alignment: .leading, spacing: PorchSpacing.sm) {
            Divider()

            ForEach(post.comments) { comment in
                commentRow(comment)
            }

            HStack(spacing: PorchSpacing.sm) {
                TextField("Write a comment...", text: $newComment)
                    .font(PorchTypography.caption)
                    .textFieldStyle(.roundedBorder)

                Button {
                    if !newComment.isEmpty {
                        onComment(newComment)
                        newComment = ""
                    }
                } label: {
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.title2)
                        .foregroundStyle(newComment.isEmpty ? PorchColor.stone.opacity(0.3) : PorchColor.terracotta)
                }
                .disabled(newComment.isEmpty)
            }
        }
    }

    private func commentRow(_ comment: Comment) -> some View {
        let commentAuthor = MockData.user(for: comment.authorID)
        return HStack(alignment: .top, spacing: PorchSpacing.sm) {
            ZStack {
                Circle()
                    .fill(PorchColor.warm)
                    .frame(width: 28, height: 28)
                Text(commentAuthor?.displayName.prefix(1).uppercased() ?? "?")
                    .font(PorchTypography.small)
                    .foregroundStyle(PorchColor.terracotta)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(commentAuthor?.displayName ?? "Unknown")
                    .font(PorchTypography.caption)
                    .foregroundStyle(PorchColor.charcoal)
                    .bold()
                Text(comment.content)
                    .font(PorchTypography.caption)
                    .foregroundStyle(PorchColor.charcoal)
                Text(comment.createdAt.porchTimestamp)
                    .font(PorchTypography.small)
                    .foregroundStyle(PorchColor.stone)
            }
        }
    }
}

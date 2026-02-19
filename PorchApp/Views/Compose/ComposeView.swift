import SwiftUI

struct ComposeView: View {
    @Bindable var appState: AppState
    @State private var content = ""
    @State private var postType: Post.PostType = .text
    @State private var selectedMood: User.Mood?
    @State private var isPosting = false
    @State private var showSuccess = false

    @Environment(\.dismiss) private var dismiss

    private let feedViewModel = FeedViewModel()

    private var characterCount: Int { content.count }
    private var isOverLimit: Bool { characterCount > Post.maxCharacters }
    private var canPost: Bool { !content.isEmpty && !isOverLimit && !isPosting }

    var body: some View {
        VStack(spacing: 0) {
            Picker("Post Type", selection: $postType) {
                Text("Text").tag(Post.PostType.text)
                Text("Status").tag(Post.PostType.status)
                Text("Photo").tag(Post.PostType.photo)
            }
            .pickerStyle(.segmented)
            .padding(.horizontal, PorchSpacing.lg)
            .padding(.top, PorchSpacing.md)

            if postType == .status {
                moodSelector
            }

            TextEditor(text: $content)
                .font(PorchTypography.body)
                .foregroundStyle(PorchColor.charcoal)
                .scrollContentBackground(.hidden)
                .padding(PorchSpacing.lg)
                .frame(minHeight: 200)

            if postType == .photo {
                photoPlaceholder
            }

            Spacer()

            bottomBar
        }
        .background(PorchColor.cream)
        .navigationTitle("New Post")
        .overlay {
            if showSuccess {
                successOverlay
            }
        }
    }

    // MARK: - Subviews

    private var moodSelector: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: PorchSpacing.sm) {
                ForEach(User.Mood.allCases, id: \.self) { mood in
                    Button {
                        selectedMood = (selectedMood == mood) ? nil : mood
                    } label: {
                        Text(mood.rawValue)
                            .font(.title2)
                            .padding(PorchSpacing.sm)
                            .background(selectedMood == mood ? PorchColor.terracotta.opacity(0.2) : PorchColor.warm)
                            .clipShape(Circle())
                    }
                }
            }
            .padding(.horizontal, PorchSpacing.lg)
            .padding(.vertical, PorchSpacing.md)
        }
    }

    private var photoPlaceholder: some View {
        Button {
            // Photo picker integration point
        } label: {
            HStack {
                Image(systemName: "photo.on.rectangle.angled")
                Text("Add Photo")
            }
            .font(PorchTypography.headline)
            .foregroundStyle(PorchColor.terracotta)
            .frame(maxWidth: .infinity)
            .padding(PorchSpacing.lg)
            .background(PorchColor.warm)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .padding(.horizontal, PorchSpacing.lg)
    }

    private var bottomBar: some View {
        HStack {
            Text("\(characterCount)/\(Post.maxCharacters)")
                .font(PorchTypography.caption)
                .foregroundStyle(isOverLimit ? .red : PorchColor.stone)

            Spacer()

            Button {
                Task { await post() }
            } label: {
                HStack(spacing: PorchSpacing.sm) {
                    if isPosting {
                        ProgressView()
                            .tint(.white)
                    }
                    Text("Post")
                        .font(PorchTypography.headline)
                }
                .foregroundStyle(.white)
                .padding(.horizontal, PorchSpacing.xl)
                .padding(.vertical, PorchSpacing.md)
                .background(canPost ? PorchColor.terracotta : PorchColor.stone.opacity(0.3))
                .clipShape(Capsule())
            }
            .disabled(!canPost)
        }
        .padding(PorchSpacing.lg)
    }

    private var successOverlay: some View {
        VStack(spacing: PorchSpacing.lg) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 64))
                .foregroundStyle(PorchColor.sage)
            Text("Posted!")
                .font(PorchTypography.title)
                .foregroundStyle(PorchColor.charcoal)
        }
        .padding(PorchSpacing.xxl)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }

    // MARK: - Actions

    private func post() async {
        isPosting = true
        let finalContent: String
        if postType == .status, let mood = selectedMood {
            finalContent = "\(mood.rawValue) \(content)"
        } else {
            finalContent = content
        }
        _ = await feedViewModel.createPost(
            finalContent,
            type: postType,
            wallOwnerID: nil,
            authorID: appState.currentUser?.id ?? UUID()
        )
        isPosting = false
        showSuccess = true
        try? await Task.sleep(for: .seconds(1.5))
        content = ""
        selectedMood = nil
        showSuccess = false
        appState.selectedTab = .feed
    }
}

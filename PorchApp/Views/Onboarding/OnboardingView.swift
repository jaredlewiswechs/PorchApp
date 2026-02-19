import SwiftUI

struct OnboardingView: View {
    @Bindable var appState: AppState
    @State private var step: OnboardingStep = .welcome
    @State private var email = ""
    @State private var password = ""
    @State private var displayName = ""
    @State private var username = ""
    @State private var isLoading = false

    private let authService = AuthService()

    enum OnboardingStep {
        case welcome
        case signIn
        case signUp
    }

    var body: some View {
        ZStack {
            PorchColor.cream.ignoresSafeArea()

            switch step {
            case .welcome:
                welcomeView
            case .signIn:
                signInView
            case .signUp:
                signUpView
            }
        }
        .animation(.easeInOut(duration: 0.3), value: step)
    }

    // MARK: - Welcome

    private var welcomeView: some View {
        VStack(spacing: PorchSpacing.xxl) {
            Spacer()

            VStack(spacing: PorchSpacing.lg) {
                ZStack {
                    RoundedRectangle(cornerRadius: 24)
                        .fill(
                            LinearGradient(
                                colors: [PorchColor.terracotta, PorchColor.sunlight],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 100, height: 100)
                    Image(systemName: "house.fill")
                        .font(.system(size: 44))
                        .foregroundStyle(.white)
                }

                Text("Porch")
                    .font(.system(size: 42, weight: .bold, design: .rounded))
                    .foregroundStyle(PorchColor.charcoal)

                Text("Where friends gather")
                    .font(PorchTypography.title)
                    .foregroundStyle(PorchColor.stone)
            }

            VStack(alignment: .leading, spacing: PorchSpacing.lg) {
                featureRow(icon: "clock", text: "Chronological feed — no algorithm")
                featureRow(icon: "heart.fill", text: "Positive reactions only")
                featureRow(icon: "person.2.fill", text: "Friends, not followers")
                featureRow(icon: "eye.slash", text: "No engagement metrics")
            }
            .padding(.horizontal, PorchSpacing.xxl)

            Spacer()

            VStack(spacing: PorchSpacing.md) {
                Button {
                    step = .signUp
                } label: {
                    Text("Get Started")
                        .font(PorchTypography.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(PorchSpacing.lg)
                        .background(PorchColor.terracotta)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }

                Button {
                    step = .signIn
                } label: {
                    Text("I already have an account")
                        .font(PorchTypography.body)
                        .foregroundStyle(PorchColor.terracotta)
                }
            }
            .padding(.horizontal, PorchSpacing.xxl)
            .padding(.bottom, PorchSpacing.xxl)
        }
    }

    // MARK: - Sign In

    private var signInView: some View {
        VStack(spacing: PorchSpacing.xl) {
            backButton
            Text("Welcome Back")
                .font(PorchTypography.largeTitle)
                .foregroundStyle(PorchColor.charcoal)

            VStack(spacing: PorchSpacing.md) {
                TextField("Email", text: $email)
                    .textFieldStyle(.roundedBorder)
                    .textContentType(.emailAddress)
                    .textInputAutocapitalization(.never)

                SecureField("Password", text: $password)
                    .textFieldStyle(.roundedBorder)
                    .textContentType(.password)
            }
            .padding(.horizontal, PorchSpacing.xxl)

            Button {
                Task { await signIn() }
            } label: {
                HStack {
                    if isLoading { ProgressView().tint(.white) }
                    Text("Sign In")
                }
                .font(PorchTypography.headline)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(PorchSpacing.lg)
                .background(PorchColor.terracotta)
                .clipShape(RoundedRectangle(cornerRadius: 14))
            }
            .disabled(isLoading)
            .padding(.horizontal, PorchSpacing.xxl)

            Spacer()
        }
        .padding(.top, PorchSpacing.xl)
    }

    // MARK: - Sign Up

    private var signUpView: some View {
        VStack(spacing: PorchSpacing.xl) {
            backButton
            Text("Join the Porch")
                .font(PorchTypography.largeTitle)
                .foregroundStyle(PorchColor.charcoal)

            VStack(spacing: PorchSpacing.md) {
                TextField("Display Name", text: $displayName)
                    .textFieldStyle(.roundedBorder)
                    .textContentType(.name)

                TextField("Username", text: $username)
                    .textFieldStyle(.roundedBorder)
                    .textInputAutocapitalization(.never)

                TextField("Email", text: $email)
                    .textFieldStyle(.roundedBorder)
                    .textContentType(.emailAddress)
                    .textInputAutocapitalization(.never)

                SecureField("Password", text: $password)
                    .textFieldStyle(.roundedBorder)
                    .textContentType(.newPassword)
            }
            .padding(.horizontal, PorchSpacing.xxl)

            Button {
                Task { await signUp() }
            } label: {
                HStack {
                    if isLoading { ProgressView().tint(.white) }
                    Text("Create Account")
                }
                .font(PorchTypography.headline)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(PorchSpacing.lg)
                .background(PorchColor.terracotta)
                .clipShape(RoundedRectangle(cornerRadius: 14))
            }
            .disabled(isLoading)
            .padding(.horizontal, PorchSpacing.xxl)

            Spacer()
        }
        .padding(.top, PorchSpacing.xl)
    }

    // MARK: - Helpers

    private var backButton: some View {
        HStack {
            Button {
                step = .welcome
            } label: {
                Image(systemName: "chevron.left")
                    .font(PorchTypography.headline)
                    .foregroundStyle(PorchColor.charcoal)
            }
            Spacer()
        }
        .padding(.horizontal, PorchSpacing.lg)
    }

    private func featureRow(icon: String, text: String) -> some View {
        HStack(spacing: PorchSpacing.md) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(PorchColor.terracotta)
                .frame(width: 32)
            Text(text)
                .font(PorchTypography.body)
                .foregroundStyle(PorchColor.charcoal)
        }
    }

    // MARK: - Auth Actions

    private func signIn() async {
        isLoading = true
        if let user = await authService.signIn(email: email, password: password) {
            appState.currentUser = user
            appState.isOnboarding = false
        }
        isLoading = false
    }

    private func signUp() async {
        isLoading = true
        if let user = await authService.signUp(
            displayName: displayName,
            username: username,
            email: email,
            password: password
        ) {
            appState.currentUser = user
            appState.isOnboarding = false
        }
        isLoading = false
    }
}

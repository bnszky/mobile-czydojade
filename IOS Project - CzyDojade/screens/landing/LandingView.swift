import SwiftUI

struct LandingView: View {

    @State private var viewModel = LandingViewModel()

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                Spacer()

                VStack(spacing: Theme.Spacing.heroText) {
                    Text(viewModel.title)
                        .font(Theme.Typography.heroTitle)
                        .foregroundStyle(Theme.Colors.onImage)
                        .accessibilityAddTraits(.isHeader)

                    Text(viewModel.description)
                        .font(Theme.Typography.heroSubtitle)
                        .foregroundStyle(Theme.Colors.onImage.opacity(Theme.Opacity.heroSubtitle))
                }
                .multilineTextAlignment(.center)
                .shadow(
                    color: Theme.Colors.shadow.opacity(Theme.Shadow.textOpacity),
                    radius: Theme.Shadow.textRadius,
                    x: 0,
                    y: Theme.Shadow.y
                )
                .padding(.horizontal, Theme.Spacing.heroTextHorizontal)

                NavigationLink {
                    MapScreenView()
                } label: {
                    Text(viewModel.buttonTitle)
                        .font(Theme.Typography.button)
                        .frame(maxWidth: .infinity)
                        .foregroundStyle(Theme.Colors.onAccent)
                        .padding(.vertical, Theme.Spacing.buttonVertical)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .tint(Theme.Colors.accent)
                .padding(.horizontal, Theme.Spacing.heroButtonHorizontal)
                .padding(.top, Theme.Spacing.heroButtonTop)
                .padding(.bottom, Theme.Spacing.heroButtonBottom)
                .accessibilityHint("Otwiera mapę zgłoszeń")
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background {
                ZStack {
                    Theme.Colors.heroOverlay

                    AsyncImage(url: viewModel.imageURL) { phase in
                        switch phase {
                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFill()
                        case .failure:
                            Color.clear
                        default:
                            ProgressView().tint(Theme.Colors.onImage)
                        }
                    }

                    LinearGradient(
                        colors: [
                            Theme.Colors.heroOverlay.opacity(Theme.Opacity.heroOverlayTop),
                            Theme.Colors.heroOverlay.opacity(Theme.Opacity.heroOverlayBottom)
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                }
                .ignoresSafeArea()
                .accessibilityHidden(true)
            }
        }
    }
}

#Preview {
    LandingView()
}

import Combine
import SwiftUI

struct MusicTheme: Identifiable, Equatable {
    let id: String
    let name: String
    let subtitle: String
    let background: Color
    let surface: Color
    let accent: Color
    let primaryText: Color
    let secondaryText: Color

    static let all: [MusicTheme] = [
        MusicTheme(
            id: "aurora",
            name: "Aurora",
            subtitle: "Cool tones, bright nights",
            background: Color(red: 0.055, green: 0.075, blue: 0.13),
            surface: Color(red: 0.105, green: 0.13, blue: 0.21),
            accent: Color(red: 0.47, green: 0.88, blue: 0.78),
            primaryText: Color(red: 0.94, green: 0.96, blue: 0.98),
            secondaryText: Color(red: 0.57, green: 0.62, blue: 0.71)
        ),
        MusicTheme(
            id: "afterglow",
            name: "Afterglow",
            subtitle: "Warm color for slow songs",
            background: Color(red: 0.14, green: 0.075, blue: 0.11),
            surface: Color(red: 0.22, green: 0.12, blue: 0.17),
            accent: Color(red: 1.0, green: 0.62, blue: 0.46),
            primaryText: Color(red: 0.99, green: 0.94, blue: 0.92),
            secondaryText: Color(red: 0.74, green: 0.61, blue: 0.62)
        ),
        MusicTheme(
            id: "evergreen",
            name: "Evergreen",
            subtitle: "A little calmer, a little greener",
            background: Color(red: 0.045, green: 0.105, blue: 0.095),
            surface: Color(red: 0.085, green: 0.17, blue: 0.15),
            accent: Color(red: 0.65, green: 0.86, blue: 0.49),
            primaryText: Color(red: 0.93, green: 0.97, blue: 0.91),
            secondaryText: Color(red: 0.59, green: 0.70, blue: 0.64)
        )
    ]
}

@MainActor
final class ThemeStore: ObservableObject {
    @Published var theme: MusicTheme

    init(theme: MusicTheme? = nil) {
        self.theme = theme ?? MusicTheme.all[0]
    }
}

struct ThemeView: View {
    @ObservedObject var themeStore: ThemeStore

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Set the mood")
                        .font(.system(size: 24, weight: .bold, design: .rounded))
                    Text("Choose a look that feels right for your listening.")
                        .font(.subheadline)
                        .foregroundStyle(themeStore.theme.secondaryText)
                }

                VStack(spacing: 12) {
                    ForEach(MusicTheme.all) { theme in
                        themeCard(theme)
                    }
                }
            }
            .padding(.horizontal, 22)
            .padding(.top, 10)
            .padding(.bottom, 24)
        }
        .scrollIndicators(.hidden)
    }

    private func themeCard(_ theme: MusicTheme) -> some View {
        let isSelected = themeStore.theme.id == theme.id

        return Button {
            withAnimation(.easeInOut(duration: 0.2)) {
                themeStore.theme = theme
            }
        } label: {
            HStack(spacing: 15) {
                RoundedRectangle(cornerRadius: 14)
                    .fill(theme.background)
                    .overlay(alignment: .bottomLeading) {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(theme.accent)
                            .frame(width: 25, height: 25)
                            .padding(8)
                    }
                    .overlay(alignment: .topTrailing) {
                        Circle()
                            .fill(theme.surface)
                            .frame(width: 18, height: 18)
                            .padding(8)
                    }
                    .frame(width: 58, height: 58)

                VStack(alignment: .leading, spacing: 5) {
                    Text(theme.name)
                        .font(.headline)
                        .foregroundStyle(themeStore.theme.primaryText)
                    Text(theme.subtitle)
                        .font(.caption)
                        .foregroundStyle(themeStore.theme.secondaryText)
                }
                Spacer()
                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .font(.system(size: 21, weight: .medium))
                    .foregroundStyle(isSelected ? themeStore.theme.accent : themeStore.theme.secondaryText)
            }
            .padding(14)
            .background(themeStore.theme.surface, in: RoundedRectangle(cornerRadius: 20))
            .overlay {
                RoundedRectangle(cornerRadius: 20)
                    .stroke(isSelected ? themeStore.theme.accent.opacity(0.65) : .clear, lineWidth: 1.5)
            }
            .contentShape(RoundedRectangle(cornerRadius: 20))
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("theme\(theme.name)")
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

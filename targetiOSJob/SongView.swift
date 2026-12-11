import SwiftUI

struct SongView: View {
    let song: Song
    let isFavorite: Bool
    let isPlaying: Bool
    let theme: MusicTheme
    let onPlay: () -> Void
    let onFavorite: () -> Void

    var body: some View {
        HStack(spacing: 13) {
            Button(action: onPlay) {
                SongArtwork(song: song, size: 58)
                    .overlay {
                        if isPlaying {
                            Image(systemName: "waveform")
                                .font(.system(size: 17, weight: .bold))
                                .foregroundStyle(.white)
                                .shadow(color: .black.opacity(0.35), radius: 5)
                        }
                    }
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Play \(song.title)")

            Button(action: onPlay) {
                VStack(alignment: .leading, spacing: 5) {
                    Text(song.title)
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(theme.primaryText)
                        .lineLimit(1)
                    Text("\(song.artist)  ·  \(song.album)")
                        .font(.caption)
                        .foregroundStyle(theme.secondaryText)
                        .lineLimit(1)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Play \(song.title) by \(song.artist)")

            Text(song.duration)
                .font(.caption.monospacedDigit())
                .foregroundStyle(theme.secondaryText)
                .fixedSize()

            Button(action: onFavorite) {
                Image(systemName: isFavorite ? "heart.fill" : "heart")
                    .font(.system(size: 17, weight: .medium))
                    .foregroundStyle(isFavorite ? theme.accent : theme.secondaryText)
                    .frame(width: 34, height: 44)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel(isFavorite ? "Remove \(song.title) from favorites" : "Add \(song.title) to favorites")
        }
        .padding(11)
        .background(theme.surface, in: RoundedRectangle(cornerRadius: 19))
    }
}

struct SongArtwork: View {
    let song: Song
    let size: CGFloat

    var body: some View {
        RoundedRectangle(cornerRadius: size * 0.25)
            .fill(
                LinearGradient(
                    colors: song.artworkColors,
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .overlay {
                Image(systemName: song.artworkSymbol)
                    .font(.system(size: size * 0.34, weight: .medium))
                    .foregroundStyle(.white.opacity(0.92))
                    .shadow(color: .black.opacity(0.2), radius: 6, y: 3)
            }
            .frame(width: size, height: size)
            .accessibilityHidden(true)
    }
}

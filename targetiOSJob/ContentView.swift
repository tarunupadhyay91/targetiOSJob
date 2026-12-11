import SwiftUI

private enum MusicTab: String, CaseIterable, Identifiable {
    case favorites = "Favorites"
    case library = "Library"
    case history = "History"
    case themes = "Themes"

    var id: String { rawValue }

    var symbol: String {
        switch self {
        case .favorites: "heart.fill"
        case .library: "music.note.list"
        case .history: "clock.arrow.circlepath"
        case .themes: "paintpalette.fill"
        }
    }
}

struct ContentView: View {
    @ObservedObject private var coordinator: PlayHistoryCoordinator
    @ObservedObject private var themeStore: ThemeStore
    @State private var selectedTab: MusicTab = .favorites
    @State private var searchText = ""

    init(coordinator: PlayHistoryCoordinator, themeStore: ThemeStore) {
        self.coordinator = coordinator
        self.themeStore = themeStore
    }

    private var visibleSongs: [Song] {
        let songs: [Song]
        switch selectedTab {
        case .favorites:
            songs = coordinator.favoriteSongs
        case .library:
            songs = coordinator.songs
        case .history:
            songs = coordinator.playHistory
        case .themes:
            songs = []
        }

        guard !searchText.isEmpty else { return songs }
        return songs.filter {
            $0.title.localizedCaseInsensitiveContains(searchText)
                || $0.artist.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            header

            if selectedTab == .themes {
                ThemeView(themeStore: themeStore)
            } else {
                songList
            }

            if let song = coordinator.currentSong {
                miniPlayer(song: song)
            }

            tabBar
        }
        .background(themeStore.theme.background.ignoresSafeArea())
        .foregroundStyle(themeStore.theme.primaryText)
        .preferredColorScheme(.dark)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("GOOD EVENING")
                        .font(.caption.weight(.bold))
                        .tracking(2.2)
                        .foregroundStyle(themeStore.theme.accent)
                    Text(selectedTab.rawValue)
                        .font(.system(size: 34, weight: .bold, design: .rounded))
                }
                Spacer()
                Image(systemName: "waveform")
                    .font(.system(size: 21, weight: .semibold))
                    .foregroundStyle(themeStore.theme.accent)
                    .frame(width: 48, height: 48)
                    .background(themeStore.theme.surface, in: Circle())
            }

            if selectedTab != .themes {
                HStack(spacing: 10) {
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(themeStore.theme.secondaryText)
                    TextField("Search songs or artists", text: $searchText)
                        .tint(themeStore.theme.accent)
                        .autocorrectionDisabled()
                }
                .font(.subheadline)
                .padding(.horizontal, 15)
                .frame(height: 48)
                .background(themeStore.theme.surface, in: RoundedRectangle(cornerRadius: 16))
            }
        }
        .padding(.horizontal, 22)
        .padding(.top, 16)
        .padding(.bottom, 18)
    }

    private var songList: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 14) {
                if selectedTab == .favorites {
                    HStack {
                        Text("YOUR COLLECTION")
                            .font(.caption.weight(.bold))
                            .tracking(1.6)
                            .foregroundStyle(themeStore.theme.secondaryText)
                        Spacer()
                        Text("\(visibleSongs.count) SONGS")
                            .font(.caption2.weight(.bold))
                            .tracking(1)
                            .foregroundStyle(themeStore.theme.accent)
                    }
                    .padding(.bottom, 2)
                }

                if visibleSongs.isEmpty {
                    emptyState
                } else {
                    ForEach(Array(visibleSongs.enumerated()), id: \.element.id) { index, song in
                        SongView(
                            song: song,
                            isFavorite: coordinator.isFavorite(song),
                            isPlaying: coordinator.currentSong?.id == song.id && coordinator.isPlaying,
                            theme: themeStore.theme,
                            onPlay: { coordinator.play(song) },
                            onFavorite: { coordinator.toggleFavorite(song) }
                        )
                        .accessibilityIdentifier("songRow\(index)")
                    }
                }
            }
            .padding(.horizontal, 22)
            .padding(.top, 5)
            .padding(.bottom, 18)
        }
        .scrollIndicators(.hidden)
    }

    private var emptyState: some View {
        VStack(spacing: 14) {
            Image(systemName: selectedTab == .favorites ? "heart" : "music.note")
                .font(.system(size: 34, weight: .light))
                .foregroundStyle(themeStore.theme.accent)
            Text(selectedTab == .favorites ? "Your favorites live here" : "No listening history yet")
                .font(.headline)
            Text(selectedTab == .favorites
                 ? "Tap the heart on a song to save it to your collection."
                 : "Press play on a song and it will show up here.")
                .font(.subheadline)
                .foregroundStyle(themeStore.theme.secondaryText)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 24)
        .padding(.vertical, 56)
        .background(themeStore.theme.surface, in: RoundedRectangle(cornerRadius: 22))
    }

    private func miniPlayer(song: Song) -> some View {
        HStack(spacing: 12) {
            SongArtwork(song: song, size: 44)
            VStack(alignment: .leading, spacing: 3) {
                Text(song.title)
                    .font(.subheadline.weight(.semibold))
                    .lineLimit(1)
                Text(song.artist)
                    .font(.caption)
                    .foregroundStyle(themeStore.theme.secondaryText)
                    .lineLimit(1)
            }
            Spacer(minLength: 4)
            Button {
                coordinator.togglePlayback()
            } label: {
                Image(systemName: coordinator.isPlaying ? "pause.fill" : "play.fill")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(themeStore.theme.accent)
                    .frame(width: 40, height: 40)
            }
            .accessibilityLabel(coordinator.isPlaying ? "Pause" : "Play")
            Button {
                coordinator.playNext()
            } label: {
                Image(systemName: "forward.end.fill")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(themeStore.theme.primaryText)
                    .frame(width: 32, height: 40)
            }
            .accessibilityLabel("Play next song")
        }
        .padding(10)
        .background(themeStore.theme.surface, in: RoundedRectangle(cornerRadius: 18))
        .overlay(alignment: .bottomLeading) {
            Capsule()
                .fill(themeStore.theme.accent)
                .frame(width: coordinator.isPlaying ? 76 : 30, height: 2)
                .padding(.leading, 16)
                .offset(y: -5)
        }
        .padding(.horizontal, 16)
        .padding(.top, 8)
    }

    private var tabBar: some View {
        HStack(spacing: 0) {
            ForEach(MusicTab.allCases) { tab in
                Button {
                    selectedTab = tab
                    searchText = ""
                } label: {
                    VStack(spacing: 6) {
                        Image(systemName: tab.symbol)
                            .font(.system(size: 18, weight: .semibold))
                        Text(tab.rawValue)
                            .font(.system(size: 10, weight: .semibold))
                    }
                    .foregroundStyle(selectedTab == tab ? themeStore.theme.accent : themeStore.theme.secondaryText)
                    .frame(maxWidth: .infinity)
                    .frame(height: 58)
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("tab\(tab.rawValue)")
            }
        }
        .padding(.horizontal, 8)
        .padding(.top, 8)
        .background(themeStore.theme.background)
        .overlay(alignment: .top) {
            Rectangle()
                .fill(themeStore.theme.surface)
                .frame(height: 1)
        }
    }
}

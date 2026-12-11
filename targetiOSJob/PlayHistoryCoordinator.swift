import Combine

@MainActor
final class PlayHistoryCoordinator: ObservableObject {
    @Published private(set) var songs: [Song]
    @Published private(set) var favoriteIDs: Set<String>
    @Published private(set) var playHistory: [Song] = []
    @Published private(set) var currentSong: Song?
    @Published private(set) var isPlaying = false

    let eventDispatcher: EventDispatcher<MusicEvent>

    var favoriteSongs: [Song] {
        songs.filter { favoriteIDs.contains($0.id) }
    }

    init(
        songs: [Song]? = nil,
        favoriteIDs: Set<String> = ["midnight-city", "pink-white"],
        eventDispatcher: EventDispatcher<MusicEvent>? = nil
    ) {
        self.songs = songs ?? Song.library
        self.favoriteIDs = favoriteIDs
        self.eventDispatcher = eventDispatcher ?? EventDispatcher()
    }

    func isFavorite(_ song: Song) -> Bool {
        favoriteIDs.contains(song.id)
    }

    func toggleFavorite(_ song: Song) {
        if favoriteIDs.contains(song.id) {
            favoriteIDs.remove(song.id)
        } else {
            favoriteIDs.insert(song.id)
        }
        eventDispatcher.dispatch(.favoriteChanged(song: song, isFavorite: isFavorite(song)))
    }

    func play(_ song: Song) {
        currentSong = song
        isPlaying = true
        playHistory.insert(song, at: 0)
        eventDispatcher.dispatch(.playbackChanged(song: song, isPlaying: true))
        eventDispatcher.dispatch(.historyUpdated(playHistory))
    }

    func togglePlayback() {
        guard let currentSong else { return }
        isPlaying.toggle()
        eventDispatcher.dispatch(.playbackChanged(song: currentSong, isPlaying: isPlaying))
    }

    func playNext() {
        guard !songs.isEmpty else { return }
        let nextIndex: Int
        if let currentSong, let currentIndex = songs.firstIndex(of: currentSong) {
            nextIndex = (currentIndex + 1) % songs.count
        } else {
            nextIndex = 0
        }
        play(songs[nextIndex])
    }
}

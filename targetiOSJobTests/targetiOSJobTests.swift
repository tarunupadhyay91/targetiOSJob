import XCTest
@testable import targetiOSJob

@MainActor
final class targetiOSJobTests: XCTestCase {
    func testFavoriteToggleUpdatesFavoriteCollection() {
        let songs = Array(Song.library.prefix(2))
        let coordinator = PlayHistoryCoordinator(songs: songs, favoriteIDs: [])

        coordinator.toggleFavorite(songs[0])
        XCTAssertEqual(coordinator.favoriteSongs.map(\.id), [songs[0].id])

        coordinator.toggleFavorite(songs[0])
        XCTAssertTrue(coordinator.favoriteSongs.isEmpty)
    }

    func testPlayingSongsUpdatesCurrentSongAndHistory() {
        let songs = Array(Song.library.prefix(2))
        let coordinator = PlayHistoryCoordinator(songs: songs, favoriteIDs: [])

        coordinator.play(songs[0])
        coordinator.playNext()

        XCTAssertEqual(coordinator.currentSong?.id, songs[1].id)
        XCTAssertTrue(coordinator.isPlaying)
        XCTAssertEqual(coordinator.playHistory.map(\.id), [songs[1].id, songs[0].id])
    }

    func testCoordinatorDispatchesEventsAndRemovesObservers() {
        let song = Song.library[0]
        let dispatcher = EventDispatcher<MusicEvent>()
        let coordinator = PlayHistoryCoordinator(
            songs: [song],
            favoriteIDs: [],
            eventDispatcher: dispatcher
        )
        var favoriteStates: [Bool] = []
        let observerID = dispatcher.observe { event in
            if case let .favoriteChanged(_, isFavorite) = event {
                favoriteStates.append(isFavorite)
            }
        }

        coordinator.toggleFavorite(song)
        dispatcher.removeObserver(observerID)
        coordinator.toggleFavorite(song)

        XCTAssertEqual(favoriteStates, [true])
    }
}

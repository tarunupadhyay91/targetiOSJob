import Foundation

enum MusicEvent {
    case favoriteChanged(song: Song, isFavorite: Bool)
    case playbackChanged(song: Song, isPlaying: Bool)
    case historyUpdated([Song])
}

@MainActor
final class EventDispatcher<Event> {
    private var observers: [UUID: (Event) -> Void] = [:]

    @discardableResult
    func observe(_ handler: @escaping (Event) -> Void) -> UUID {
        let id = UUID()
        observers[id] = handler
        return id
    }

    func removeObserver(_ id: UUID) {
        observers.removeValue(forKey: id)
    }

    func dispatch(_ event: Event) {
        for observer in Array(observers.values) {
            observer(event)
        }
    }
}

import SwiftUI

struct Song: Identifiable, Hashable {
    let id: String
    let title: String
    let artist: String
    let album: String
    let duration: String
    let artworkSymbol: String
    let artworkColors: [Color]

    static let library: [Song] = [
        Song(
            id: "midnight-city",
            title: "Midnight City",
            artist: "M83",
            album: "Hurry Up, We're Dreaming",
            duration: "4:03",
            artworkSymbol: "moon.stars.fill",
            artworkColors: [Color(red: 0.42, green: 0.27, blue: 0.78), Color(red: 0.12, green: 0.18, blue: 0.48)]
        ),
        Song(
            id: "pink-white",
            title: "Pink + White",
            artist: "Frank Ocean",
            album: "Blonde",
            duration: "3:04",
            artworkSymbol: "sun.max.fill",
            artworkColors: [Color(red: 0.92, green: 0.49, blue: 0.39), Color(red: 0.67, green: 0.25, blue: 0.43)]
        ),
        Song(
            id: "the-less-i-know",
            title: "The Less I Know The Better",
            artist: "Tame Impala",
            album: "Currents",
            duration: "3:36",
            artworkSymbol: "sparkles",
            artworkColors: [Color(red: 0.18, green: 0.65, blue: 0.65), Color(red: 0.12, green: 0.31, blue: 0.53)]
        ),
        Song(
            id: "telepatia",
            title: "telepatía",
            artist: "Kali Uchis",
            album: "Sin Miedo",
            duration: "2:40",
            artworkSymbol: "heart.fill",
            artworkColors: [Color(red: 0.87, green: 0.33, blue: 0.52), Color(red: 0.48, green: 0.20, blue: 0.53)]
        ),
        Song(
            id: "sweet-disposition",
            title: "Sweet Disposition",
            artist: "The Temper Trap",
            album: "Conditions",
            duration: "3:54",
            artworkSymbol: "cloud.sun.fill",
            artworkColors: [Color(red: 0.93, green: 0.57, blue: 0.31), Color(red: 0.57, green: 0.28, blue: 0.38)]
        ),
        Song(
            id: "nights",
            title: "Nights",
            artist: "Frank Ocean",
            album: "Blonde",
            duration: "5:07",
            artworkSymbol: "moon.fill",
            artworkColors: [Color(red: 0.32, green: 0.43, blue: 0.82), Color(red: 0.18, green: 0.20, blue: 0.48)]
        )
    ]
}


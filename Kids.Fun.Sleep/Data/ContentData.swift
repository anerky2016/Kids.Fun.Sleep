import Foundation

class ContentData: ObservableObject {
    @Published var sleepSounds: [SleepSound] = []
    @Published var sleepStories: [SleepStory] = []
    @Published var meditations: [Meditation] = []
    
    init() {
        loadContent()
    }
    
    private func loadContent() {
        loadSleepSounds()
        loadSleepStories()
        loadMeditations()
    }
    
    private func loadSleepSounds() {
        sleepSounds = [
            SleepSound(
                name: "Rainbow Rain",
                fileName: "rainbow_rain",
                category: .nature,
                description: "Gentle rain with rainbow energy",
                duration: nil
            ),
            SleepSound(
                name: "Unity Waves",
                fileName: "unity_waves",
                category: .nature,
                description: "Ocean waves symbolizing togetherness and acceptance",
                duration: nil
            ),
            SleepSound(
                name: "Equality Fireplace",
                fileName: "equality_fireplace",
                category: .ambient,
                description: "Cozy warmth symbolizing inclusivity and love",
                duration: nil
            ),
            SleepSound(
                name: "Pride Noise",
                fileName: "pride_noise",
                category: .noise,
                description: "Neutral, affirming white noise for focus",
                duration: nil
            ),
            SleepSound(
                name: "Love Noise",
                fileName: "love_noise",
                category: .noise,
                description: "Soft pink noise emphasizing comfort and love",
                duration: nil
            ),
            SleepSound(
                name: "Deep Pride",
                fileName: "deep_pride",
                category: .noise,
                description: "Grounding brown noise for deep, proud sleep",
                duration: nil
            ),
            SleepSound(
                name: "Acceptance Fan",
                fileName: "acceptance_fan",
                category: .ambient,
                description: "Gentle fan sounds for comfort and acceptance",
                duration: nil
            ),
            SleepSound(
                name: "Rainbow Forest",
                fileName: "rainbow_forest",
                category: .nature,
                description: "Forest ambience with magical rainbow energy",
                duration: nil
            )
        ]
    }
    
    private func loadSleepStories() {
        sleepStories = [
            SleepStory(
                title: "The Rainbow Cabin",
                fileName: "rainbow_cabin",
                narrator: "Alex",
                category: .cozy,
                duration: 15 * 60, // 15 minutes
                description: "A warm, welcoming story about a cabin where everyone belongs"
            ),
            SleepStory(
                title: "Ocean of Acceptance",
                fileName: "ocean_acceptance",
                narrator: "Jordan",
                category: .nature,
                duration: 20 * 60, // 20 minutes
                description: "Drift away with gentle waves of love and acceptance"
            ),
            SleepStory(
                title: "Starlight Pride",
                fileName: "starlight_pride",
                narrator: "Taylor",
                category: .scifi,
                duration: 18 * 60, // 18 minutes
                description: "A peaceful journey celebrating your authentic self"
            ),
            SleepStory(
                title: "Mountain Sanctuary",
                fileName: "mountain_sanctuary",
                narrator: "River",
                category: .nature,
                duration: 22 * 60, // 22 minutes
                description: "Find peace in a mountain sanctuary for all souls"
            ),
            SleepStory(
                title: "Garden of Love",
                fileName: "garden_love",
                narrator: "Sage",
                category: .fantasy,
                duration: 16 * 60, // 16 minutes
                description: "A magical garden where love grows in all forms"
            )
        ]
    }
    
    private func loadMeditations() {
        meditations = [
            Meditation(
                title: "Pride Breathing",
                fileName: "pride_breathing",
                theme: .breathing,
                duration: 3 * 60, // 3 minutes
                description: "Breathe in love, breathe out acceptance - a pride-centered breathing exercise"
            ),
            Meditation(
                title: "Authentic Self Body Scan",
                fileName: "authentic_body_scan",
                theme: .bodyScan,
                duration: 5 * 60, // 5 minutes
                description: "Progressive relaxation celebrating your authentic self"
            ),
            Meditation(
                title: "LGBTQ+ Gratitude Practice",
                fileName: "lgbtq_gratitude",
                theme: .gratitude,
                duration: 3 * 60, // 3 minutes
                description: "Reflect on the love, acceptance, and community in your life"
            ),
            Meditation(
                title: "Safe Space Relaxation",
                fileName: "safe_space_relaxation",
                theme: .relaxation,
                duration: 7 * 60, // 7 minutes
                description: "Complete relaxation in your safe, accepting space"
            ),
            Meditation(
                title: "Rainbow Breathing (4-7-8)",
                fileName: "rainbow_breathing_478",
                theme: .breathing,
                duration: 5 * 60, // 5 minutes
                description: "The 4-7-8 breathing technique with pride energy for deep sleep"
            ),
            Meditation(
                title: "Authentic Self Relaxation",
                fileName: "authentic_self_relaxation",
                theme: .relaxation,
                duration: 7 * 60, // 7 minutes
                description: "Release tension and embrace your authentic self through progressive relaxation"
            )
        ]
    }
    
    // MARK: - Filtering Methods
    
    func getSoundsByCategory(_ category: SleepSound.SoundCategory) -> [SleepSound] {
        return sleepSounds.filter { $0.category == category }
    }
    
    func getStoriesByCategory(_ category: SleepStory.StoryCategory) -> [SleepStory] {
        return sleepStories.filter { $0.category == category }
    }
    
    func getStoriesByNarrator(_ narrator: String) -> [SleepStory] {
        return sleepStories.filter { $0.narrator == narrator }
    }
    
    func getMeditationsByTheme(_ theme: Meditation.MeditationTheme) -> [Meditation] {
        return meditations.filter { $0.theme == theme }
    }
    
    func getMeditationsByDuration(_ maxDuration: TimeInterval) -> [Meditation] {
        return meditations.filter { $0.duration <= maxDuration }
    }
}

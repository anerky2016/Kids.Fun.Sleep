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
                name: "Rain",
                fileName: "rain",
                category: .nature,
                description: "Gentle rain falling on leaves",
                duration: nil
            ),
            SleepSound(
                name: "Ocean Waves",
                fileName: "ocean",
                category: .nature,
                description: "Calming ocean waves",
                duration: nil
            ),
            SleepSound(
                name: "Fireplace",
                fileName: "fireplace",
                category: .ambient,
                description: "Crackling fireplace sounds",
                duration: nil
            ),
            SleepSound(
                name: "White Noise",
                fileName: "white_noise",
                category: .noise,
                description: "Consistent white noise",
                duration: nil
            ),
            SleepSound(
                name: "Pink Noise",
                fileName: "pink_noise",
                category: .noise,
                description: "Soothing pink noise",
                duration: nil
            ),
            SleepSound(
                name: "Brown Noise",
                fileName: "brown_noise",
                category: .noise,
                description: "Deep brown noise",
                duration: nil
            ),
            SleepSound(
                name: "Fan",
                fileName: "fan",
                category: .ambient,
                description: "Gentle fan sounds",
                duration: nil
            ),
            SleepSound(
                name: "Forest",
                fileName: "forest",
                category: .nature,
                description: "Forest ambience with birds",
                duration: nil
            )
        ]
    }
    
    private func loadSleepStories() {
        sleepStories = [
            SleepStory(
                title: "The Cozy Cabin",
                fileName: "cozy_cabin",
                narrator: "Sarah",
                category: .cozy,
                duration: 15 * 60, // 15 minutes
                description: "A warm story about a peaceful cabin in the woods"
            ),
            SleepStory(
                title: "Ocean Dreams",
                fileName: "ocean_dreams",
                narrator: "Michael",
                category: .nature,
                duration: 20 * 60, // 20 minutes
                description: "Drift away with gentle ocean waves"
            ),
            SleepStory(
                title: "Starlight Journey",
                fileName: "starlight_journey",
                narrator: "Emma",
                category: .scifi,
                duration: 18 * 60, // 18 minutes
                description: "A peaceful journey through the stars"
            ),
            SleepStory(
                title: "Mountain Retreat",
                fileName: "mountain_retreat",
                narrator: "David",
                category: .nature,
                duration: 22 * 60, // 22 minutes
                description: "Find peace in a mountain sanctuary"
            ),
            SleepStory(
                title: "Garden of Dreams",
                fileName: "garden_dreams",
                narrator: "Lisa",
                category: .fantasy,
                duration: 16 * 60, // 16 minutes
                description: "A magical garden where dreams bloom"
            )
        ]
    }
    
    private func loadMeditations() {
        meditations = [
            Meditation(
                title: "Deep Breathing",
                fileName: "deep_breathing",
                theme: .breathing,
                duration: 3 * 60, // 3 minutes
                description: "Simple breathing exercise to calm your mind"
            ),
            Meditation(
                title: "Body Scan",
                fileName: "body_scan",
                theme: .bodyScan,
                duration: 5 * 60, // 5 minutes
                description: "Progressive relaxation through body awareness"
            ),
            Meditation(
                title: "Gratitude Practice",
                fileName: "gratitude",
                theme: .gratitude,
                duration: 3 * 60, // 3 minutes
                description: "Reflect on the positive moments of your day"
            ),
            Meditation(
                title: "Evening Relaxation",
                fileName: "evening_relaxation",
                theme: .relaxation,
                duration: 7 * 60, // 7 minutes
                description: "Complete relaxation to prepare for sleep"
            ),
            Meditation(
                title: "4-7-8 Breathing",
                fileName: "breathing_478",
                theme: .breathing,
                duration: 5 * 60, // 5 minutes
                description: "The 4-7-8 breathing technique for deep sleep"
            ),
            Meditation(
                title: "Progressive Muscle Relaxation",
                fileName: "muscle_relaxation",
                theme: .relaxation,
                duration: 7 * 60, // 7 minutes
                description: "Release tension through progressive muscle relaxation"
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

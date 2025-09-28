import Foundation

// MARK: - Audio Content Models

struct SleepSound: Identifiable, Codable {
    let id = UUID()
    let name: String
    let fileName: String
    let category: SoundCategory
    let description: String
    let duration: TimeInterval?
    
    enum SoundCategory: String, CaseIterable, Codable {
        case nature = "Nature"
        case ambient = "Ambient"
        case noise = "Noise"
        case music = "Music"
    }
}

struct SleepStory: Identifiable, Codable {
    let id = UUID()
    let title: String
    let fileName: String
    let narrator: String
    let category: StoryCategory
    let duration: TimeInterval
    let description: String
    
    enum StoryCategory: String, CaseIterable, Codable {
        case cozy = "Cozy"
        case nature = "Nature"
        case fantasy = "Fantasy"
        case scifi = "Sci-Fi"
    }
}

struct Meditation: Identifiable, Codable {
    let id = UUID()
    let title: String
    let fileName: String
    let theme: MeditationTheme
    let duration: TimeInterval
    let description: String
    
    enum MeditationTheme: String, CaseIterable, Codable {
        case breathing = "Breathing"
        case bodyScan = "Body Scan"
        case gratitude = "Gratitude"
        case relaxation = "Relaxation"
    }
}

// MARK: - Session Models

struct AudioSession: Identifiable, Codable {
    let id = UUID()
    let content: SessionContent
    let startTime: Date
    var endTime: Date?
    var duration: TimeInterval {
        let end = endTime ?? Date()
        return end.timeIntervalSince(startTime)
    }
    
    enum SessionContent: Codable {
        case sound(SleepSound)
        case story(SleepStory)
        case meditation(Meditation)
    }
}

// MARK: - Timer Models

enum SleepTimer: CaseIterable, Hashable {
    case fifteenMinutes
    case thirtyMinutes
    case sixtyMinutes
    case endOfTrack
    case custom(TimeInterval)
    
    var displayName: String {
        switch self {
        case .fifteenMinutes:
            return "15 minutes"
        case .thirtyMinutes:
            return "30 minutes"
        case .sixtyMinutes:
            return "60 minutes"
        case .endOfTrack:
            return "End of track"
        case .custom(let interval):
            return formatTime(interval)
        }
    }
    
    var duration: TimeInterval? {
        switch self {
        case .fifteenMinutes:
            return 15 * 60
        case .thirtyMinutes:
            return 30 * 60
        case .sixtyMinutes:
            return 60 * 60
        case .endOfTrack:
            return nil
        case .custom(let interval):
            return interval
        }
    }
    
    private func formatTime(_ interval: TimeInterval) -> String {
        let hours = Int(interval) / 3600
        let minutes = Int(interval) % 3600 / 60
        
        if hours > 0 {
            return "\(hours)h \(minutes)m"
        } else {
            return "\(minutes)m"
        }
    }
    
    static var allCases: [SleepTimer] {
        return [.fifteenMinutes, .thirtyMinutes, .sixtyMinutes, .endOfTrack]
    }
}

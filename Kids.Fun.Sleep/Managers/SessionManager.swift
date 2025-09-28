import Foundation
import Combine

class SessionManager: ObservableObject {
    @Published var recentSessions: [AudioSession] = []
    @Published var currentStreak: Int = 0
    @Published var totalSessions: Int = 0
    @Published var averageSessionDuration: TimeInterval = 0
    
    private let userDefaults = UserDefaults.standard
    private let sessionsKey = "recentSessions"
    private let streakKey = "currentStreak"
    private let totalSessionsKey = "totalSessions"
    
    init() {
        loadData()
    }
    
    // MARK: - Session Management
    
    func startSession(_ content: AudioSession.SessionContent) -> AudioSession {
        let session = AudioSession(content: content, startTime: Date())
        return session
    }
    
    func endSession(_ session: AudioSession) {
        var completedSession = session
        completedSession.endTime = Date()
        
        recentSessions.insert(completedSession, at: 0)
        
        // Keep only last 20 sessions
        if recentSessions.count > 20 {
            recentSessions = Array(recentSessions.prefix(20))
        }
        
        updateStats()
        saveData()
    }
    
    // MARK: - Statistics
    
    private func updateStats() {
        totalSessions = userDefaults.integer(forKey: totalSessionsKey) + 1
        userDefaults.set(totalSessions, forKey: totalSessionsKey)
        
        // Update streak
        updateStreak()
        
        // Calculate average session duration
        let totalDuration = recentSessions.reduce(0) { $0 + $1.duration }
        averageSessionDuration = recentSessions.isEmpty ? 0 : totalDuration / Double(recentSessions.count)
    }
    
    private func updateStreak() {
        let calendar = Calendar.current
        let today = Date()
        
        // Check if user had a session yesterday
        let yesterday = calendar.date(byAdding: .day, value: -1, to: today)!
        let hadSessionYesterday = recentSessions.contains { session in
            calendar.isDate(session.startTime, inSameDayAs: yesterday)
        }
        
        // Check if user had a session today
        let hadSessionToday = recentSessions.contains { session in
            calendar.isDate(session.startTime, inSameDayAs: today)
        }
        
        if hadSessionToday {
            // Continue or start streak
            if hadSessionYesterday || currentStreak == 0 {
                currentStreak += 1
            }
        } else if !hadSessionYesterday && currentStreak > 0 {
            // Break streak if no session yesterday and no session today
            currentStreak = 0
        }
        
        userDefaults.set(currentStreak, forKey: streakKey)
    }
    
    // MARK: - Data Persistence
    
    private func loadData() {
        // Load recent sessions
        if let data = userDefaults.data(forKey: sessionsKey),
           let sessions = try? JSONDecoder().decode([AudioSession].self, from: data) {
            recentSessions = sessions
        }
        
        // Load streak
        currentStreak = userDefaults.integer(forKey: streakKey)
        
        // Load total sessions
        totalSessions = userDefaults.integer(forKey: totalSessionsKey)
        
        // Calculate average duration
        let totalDuration = recentSessions.reduce(0) { $0 + $1.duration }
        averageSessionDuration = recentSessions.isEmpty ? 0 : totalDuration / Double(recentSessions.count)
    }
    
    private func saveData() {
        // Save recent sessions
        if let data = try? JSONEncoder().encode(recentSessions) {
            userDefaults.set(data, forKey: sessionsKey)
        }
    }
    
    // MARK: - Quick Actions
    
    func getLastSession() -> AudioSession? {
        return recentSessions.first
    }
    
    func getSessionsForToday() -> [AudioSession] {
        let calendar = Calendar.current
        let today = Date()
        
        return recentSessions.filter { session in
            calendar.isDate(session.startTime, inSameDayAs: today)
        }
    }
    
    func getSessionsForWeek() -> [AudioSession] {
        let calendar = Calendar.current
        let weekAgo = calendar.date(byAdding: .day, value: -7, to: Date())!
        
        return recentSessions.filter { session in
            session.startTime >= weekAgo
        }
    }
}

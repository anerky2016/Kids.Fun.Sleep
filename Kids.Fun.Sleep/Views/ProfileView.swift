import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var sessionManager: SessionManager
    @State private var showingReminderSettings = false
    @State private var showingAbout = false
    
    var body: some View {
        NavigationView {
            List {
                // Stats Section
                Section {
                    VStack(spacing: 16) {
                        // Current Streak
                        HStack {
                            Image(systemName: "flame.fill")
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: [.red, .orange, .yellow],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .font(.title2)
                            
                            VStack(alignment: .leading) {
                                Text("\(sessionManager.currentStreak)")
                                    .font(.title)
                                    .fontWeight(.bold)
                                    .foregroundStyle(
                                        LinearGradient(
                                            colors: [.red, .orange, .yellow],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                Text("Day Streak")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            
                            Spacer()
                        }
                        
                        Divider()
                        
                        // Total Sessions
                        HStack {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: [.purple, .pink, .blue],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .font(.title2)
                            
                            VStack(alignment: .leading) {
                                Text("\(sessionManager.totalSessions)")
                                    .font(.title)
                                    .fontWeight(.bold)
                                    .foregroundStyle(
                                        LinearGradient(
                                            colors: [.purple, .pink, .blue],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                Text("Total Sessions")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            
                            Spacer()
                        }
                        
                        Divider()
                        
                        // Average Duration
                        HStack {
                            Image(systemName: "clock.fill")
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: [.green, .blue, .purple],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .font(.title2)
                            
                            VStack(alignment: .leading) {
                                Text(formatDuration(sessionManager.averageSessionDuration))
                                    .font(.title)
                                    .fontWeight(.bold)
                                    .foregroundStyle(
                                        LinearGradient(
                                            colors: [.green, .blue, .purple],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                Text("Avg. Duration")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            
                            Spacer()
                        }
                    }
                    .padding()
                } header: {
                    Text("Your Progress")
                }
                
                // Settings Section
                Section {
                    NavigationLink(destination: ReminderSettingsView()) {
                        HStack {
                            Image(systemName: "bell.fill")
                                .foregroundColor(.blue)
                            Text("Sleep Reminders")
                        }
                    }
                    
                    NavigationLink(destination: TimerSettingsView()) {
                        HStack {
                            Image(systemName: "timer")
                                .foregroundColor(.blue)
                            Text("Timer Settings")
                        }
                    }
                    
                    NavigationLink(destination: AudioSettingsView()) {
                        HStack {
                            Image(systemName: "speaker.wave.2.fill")
                                .foregroundColor(.blue)
                            Text("Audio Settings")
                        }
                    }
                } header: {
                    Text("Settings")
                }
                
                // Content Section
                Section {
                    NavigationLink(destination: DownloadsView()) {
                        HStack {
                            Image(systemName: "arrow.down.circle.fill")
                                .foregroundColor(.green)
                            Text("Downloads")
                        }
                    }
                    
                    NavigationLink(destination: FavoritesView()) {
                        HStack {
                            Image(systemName: "heart.fill")
                                .foregroundColor(.red)
                            Text("Favorites")
                        }
                    }
                } header: {
                    Text("Content")
                }
                
                // Support Section
                Section {
                    NavigationLink(destination: AboutView()) {
                        HStack {
                            Image(systemName: "info.circle.fill")
                                .foregroundColor(.blue)
                            Text("About")
                        }
                    }
                    
                    NavigationLink(destination: HelpView()) {
                        HStack {
                            Image(systemName: "questionmark.circle.fill")
                                .foregroundColor(.blue)
                            Text("Help & Support")
                        }
                    }
                    
                    NavigationLink(destination: PrivacyView()) {
                        HStack {
                            Image(systemName: "lock.fill")
                                .foregroundColor(.blue)
                            Text("Privacy Policy")
                        }
                    }
                } header: {
                    Text("Support")
                }
            }
            .navigationTitle("Your Journey")
            .background(AnimatedRainbowBackground())
        }
    }
    
    private func formatDuration(_ duration: TimeInterval) -> String {
        let minutes = Int(duration) / 60
        let seconds = Int(duration) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
}

// MARK: - Settings Views

struct ReminderSettingsView: View {
    @State private var isReminderEnabled = false
    @State private var reminderTime = Date()
    
    var body: some View {
        List {
            Section {
                Toggle("Enable Sleep Reminders", isOn: $isReminderEnabled)
                
                if isReminderEnabled {
                    DatePicker("Reminder Time", selection: $reminderTime, displayedComponents: .hourAndMinute)
                }
            } header: {
                Text("Sleep Reminders")
            } footer: {
                Text("Get gentle reminders to start your bedtime routine")
            }
        }
        .navigationTitle("Reminders")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct TimerSettingsView: View {
    @State private var defaultTimer: SleepTimer = .thirtyMinutes
    @State private var fadeOutEnabled = true
    @State private var fadeOutDuration: Double = 5.0
    
    var body: some View {
        List {
            Section {
                Picker("Default Timer", selection: $defaultTimer) {
                    ForEach(SleepTimer.allCases, id: \.displayName) { timer in
                        Text(timer.displayName).tag(timer)
                    }
                }
            } header: {
                Text("Default Settings")
            }
            
            Section {
                Toggle("Fade Out", isOn: $fadeOutEnabled)
                
                if fadeOutEnabled {
                    VStack(alignment: .leading) {
                        Text("Fade Out Duration: \(Int(fadeOutDuration)) seconds")
                        Slider(value: $fadeOutDuration, in: 1...30, step: 1)
                    }
                }
            } header: {
                Text("Audio Settings")
            }
        }
        .navigationTitle("Timer Settings")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct AudioSettingsView: View {
    @State private var volume: Double = 0.8
    @State private var hapticFeedback = true
    @State private var backgroundPlayback = true
    
    var body: some View {
        List {
            Section {
                VStack(alignment: .leading) {
                    Text("Volume: \(Int(volume * 100))%")
                    Slider(value: $volume, in: 0...1, step: 0.1)
                }
            } header: {
                Text("Audio")
            }
            
            Section {
                Toggle("Haptic Feedback", isOn: $hapticFeedback)
                Toggle("Background Playback", isOn: $backgroundPlayback)
            } header: {
                Text("Playback")
            }
        }
        .navigationTitle("Audio Settings")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct DownloadsView: View {
    var body: some View {
        List {
            Section {
                Text("No downloads yet")
                    .foregroundColor(.secondary)
            } header: {
                Text("Downloaded Content")
            } footer: {
                Text("Download content for offline listening")
            }
        }
        .navigationTitle("Downloads")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct FavoritesView: View {
    var body: some View {
        List {
            Section {
                Text("No favorites yet")
                    .foregroundColor(.secondary)
            } header: {
                Text("Favorite Content")
            } footer: {
                Text("Tap the heart icon on any content to add it to favorites")
            }
        }
        .navigationTitle("Favorites")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct AboutView: View {
    var body: some View {
        List {
            Section {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Pride Sleep App")
                        .font(.headline)
                    Text("Version 1.0.0")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            } header: {
                Text("App Information")
            }
            
            Section {
                Text("A modern, inclusive sleep app designed to help LGBTQ+ individuals and allies fall asleep faster and sleep more soundly. Built with love, acceptance, and pride.")
            } header: {
                Text("About")
            }
        }
        .navigationTitle("About")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct HelpView: View {
    var body: some View {
        List {
            Section {
                Text("How to use Sleep App")
                    .font(.headline)
            } header: {
                Text("Getting Started")
            }
            
            Section {
                Text("Frequently Asked Questions")
                    .font(.headline)
            } header: {
                Text("FAQ")
            }
        }
        .navigationTitle("Help & Support")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct PrivacyView: View {
    var body: some View {
        List {
            Section {
                Text("Privacy Policy content goes here...")
            } header: {
                Text("Privacy Policy")
            }
        }
        .navigationTitle("Privacy Policy")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    ProfileView()
        .environmentObject(SessionManager())
}

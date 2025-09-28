import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var sessionManager: SessionManager
    @Environment(\.colorScheme) var colorScheme
    @State private var showingReminderSettings = false
    @State private var showingAbout = false
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Header Section
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Your Journey")
                            .font(.system(size: 28, weight: .bold, design: .rounded))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [
                                        Color(hex: "#E8A9E6"), // Lavender
                                        Color(hex: "#FFCBA4"), // Coral
                                        Color(hex: "#A4E5E0"), // Teal
                                        Color(hex: "#C0C2FF")  // Soft Blue
                                    ],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .shadow(color: .black.opacity(0.3), radius: 1, x: 0, y: 1)

                        Text("Progress with pride.")
                            .font(.system(size: 14, weight: .regular))
                            .foregroundColor(colorScheme == .dark ? Color(hex: "#B0B0B0") : Color(hex: "#707070"))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 16)
                    
                    // Affirmation Banner
                    Text("Sleep in your truth.")
                        .font(.system(size: 16, weight: .medium))
                        .multilineTextAlignment(.center)
                        .foregroundStyle(
                            LinearGradient(
                                colors: [
                                    Color(hex: "#E8A9E6"), // Lavender
                                    Color(hex: "#FFCBA4"), // Coral
                                    Color(hex: "#A4E5E0"), // Teal
                                    Color(hex: "#C0C2FF")  // Soft Blue
                                ],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(maxWidth: .infinity)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 16)
                    
                    // Your Progress Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Your Progress")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(colorScheme == .dark ? .white : Color(hex: "#222222"))
                            .padding(.horizontal, 20)
                        
                        // Progress Cards
                        VStack(spacing: 12) {
                            // Current Streak Card
                            ProfileProgressCard(
                                icon: "flame.fill",
                                value: "\(sessionManager.currentStreak)",
                                label: "Day Streak",
                                gradientColors: [Color(hex: "#FF6B6B"), Color(hex: "#FF8E53")]
                            )
                            
                            // Total Sessions Card
                            ProfileProgressCard(
                                icon: "checkmark.circle.fill",
                                value: "\(sessionManager.totalSessions)",
                                label: "Total Sessions",
                                gradientColors: [Color(hex: "#A4E5E0"), Color(hex: "#E8A9E6")]
                            )
                            
                            // Average Duration Card
                            ProfileProgressCard(
                                icon: "clock.fill",
                                value: formatDuration(sessionManager.averageSessionDuration),
                                label: "Avg. Duration",
                                gradientColors: [Color(hex: "#FF6B9D"), Color(hex: "#E8A9E6")]
                            )
                        }
                        .padding(.horizontal, 20)
                    }
                    
                    // Settings Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Settings")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(colorScheme == .dark ? .white : Color(hex: "#222222"))
                            .padding(.horizontal, 20)
                        
                        VStack(spacing: 12) {
                            SettingsCard(
                                icon: "bell.fill",
                                title: "Sleep Reminders",
                                gradientColors: [Color(hex: "#E8A9E6"), Color(hex: "#FF6B9D")]
                            ) {
                                ReminderSettingsView()
                            }
                            
                            SettingsCard(
                                icon: "timer",
                                title: "Timer Settings",
                                gradientColors: [Color(hex: "#A4E5E0"), Color(hex: "#C0C2FF")]
                            ) {
                                TimerSettingsView()
                            }
                            
                            SettingsCard(
                                icon: "speaker.wave.2.fill",
                                title: "Audio Settings",
                                gradientColors: [Color(hex: "#FFCBA4"), Color(hex: "#FF6B9D")]
                            ) {
                                AudioSettingsView()
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                    
                    // Content Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Content")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(colorScheme == .dark ? .white : Color(hex: "#222222"))
                            .padding(.horizontal, 20)
                        
                        VStack(spacing: 12) {
                            SettingsCard(
                                icon: "arrow.down.circle.fill",
                                title: "Downloads",
                                gradientColors: [Color(hex: "#A4E5E0"), Color(hex: "#C0C2FF")]
                            ) {
                                DownloadsView()
                            }
                            
                            SettingsCard(
                                icon: "heart.fill",
                                title: "Favorites",
                                gradientColors: [Color(hex: "#FF6B9D"), Color(hex: "#E6A5A5")]
                            ) {
                                FavoritesView()
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                    
                    // Support Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Support")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(colorScheme == .dark ? .white : Color(hex: "#222222"))
                            .padding(.horizontal, 20)
                        
                        VStack(spacing: 12) {
                            SettingsCard(
                                icon: "info.circle.fill",
                                title: "About",
                                gradientColors: [Color(hex: "#E8A9E6"), Color(hex: "#A4E5E0")]
                            ) {
                                AboutView()
                            }
                            
                            SettingsCard(
                                icon: "questionmark.circle.fill",
                                title: "Help & Support",
                                gradientColors: [Color(hex: "#A4E5E0"), Color(hex: "#FF6B9D")]
                            ) {
                                HelpView()
                            }
                            
                            SettingsCard(
                                icon: "lock.fill",
                                title: "Privacy Policy",
                                gradientColors: [Color(hex: "#C0C2FF"), Color(hex: "#A4E5E0")]
                            ) {
                                PrivacyView()
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                }
                .padding(.bottom, 20)
            }
            .navigationTitle("")
            .navigationBarTitleDisplayMode(.inline)
            .background(
                LinearGradient(
                    colors: colorScheme == .dark ? 
                        [Color(hex: "#0D0E1A"), Color(hex: "#1A1C2C")] :
                        [Color(hex: "#FFFFFF"), Color(hex: "#F7F5F9")],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
        }
    }
    
    private func formatDuration(_ duration: TimeInterval) -> String {
        let minutes = Int(duration) / 60
        let seconds = Int(duration) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
}

// MARK: - Custom Card Components

struct ProfileProgressCard: View {
    let icon: String
    let value: String
    let label: String
    let gradientColors: [Color]
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 24, weight: .medium))
                .foregroundStyle(
                    LinearGradient(
                        colors: gradientColors,
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
            
            VStack(alignment: .leading, spacing: 4) {
                Text(value)
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(colorScheme == .dark ? .white : Color(hex: "#222222"))
                Text(label)
                    .font(.system(size: 14, weight: .regular))
                    .foregroundColor(colorScheme == .dark ? Color(hex: "#A0A0A0") : Color(hex: "#808080"))
            }
            
            Spacer()
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(colorScheme == .dark ? Color.clear : Color.white)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(
                            LinearGradient(
                                colors: gradientColors.map { $0.opacity(0.4) },
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1
                        )
                )
        )
        .shadow(
            color: colorScheme == .dark ? .black.opacity(0.05) : Color(hex: "#E0E0E0"),
            radius: 2, x: 0, y: 1
        )
    }
}

struct SettingsCard<Destination: View>: View {
    let icon: String
    let title: String
    let gradientColors: [Color]
    let destination: () -> Destination
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        NavigationLink(destination: destination()) {
            HStack(spacing: 16) {
                Image(systemName: icon)
                    .font(.system(size: 24, weight: .medium))
                    .foregroundStyle(
                        LinearGradient(
                            colors: gradientColors,
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                
                Text(title)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(colorScheme == .dark ? .white : Color(hex: "#222222"))
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(colorScheme == .dark ? Color(hex: "#808080") : Color(hex: "#999999"))
            }
            .padding(20)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(colorScheme == .dark ? Color.clear : Color.white)
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(
                                LinearGradient(
                                    colors: gradientColors.map { $0.opacity(0.4) },
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 1
                            )
                    )
            )
            .shadow(
                color: colorScheme == .dark ? .black.opacity(0.05) : Color(hex: "#E0E0E0"),
                radius: 2, x: 0, y: 1
            )
        }
        .buttonStyle(PlainButtonStyle())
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

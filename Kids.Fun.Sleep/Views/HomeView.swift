import SwiftUI

struct HomeView: View {
    @EnvironmentObject var audioManager: AudioManager
    @EnvironmentObject var sessionManager: SessionManager
    @StateObject private var contentData = ContentData()
    
    @State private var selectedTimer: SleepTimer = .thirtyMinutes
    @State private var showingTimerPicker = false
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Welcome Section
                    welcomeSection
                    
                    // Quick Start Section
                    quickStartSection
                    
                    // Recently Played Section
                    if !sessionManager.recentSessions.isEmpty {
                        recentlyPlayedSection
                    }
                    
                    // Quick Timer Section
                    quickTimerSection
                    
                    // Stats Section
                    statsSection
                }
                .padding()
            }
            .navigationTitle("Pride Sleep")
            .background(Color(.systemGroupedBackground))
        }
        .sheet(isPresented: $showingTimerPicker) {
            TimerPickerView(selectedTimer: $selectedTimer)
        }
    }
    
    // MARK: - Welcome Section
    
    private var welcomeSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Good evening, beautiful soul")
                .font(.title2)
                .fontWeight(.semibold)
            
            Text("Ready for a peaceful night's sleep in your safe space?")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(
            LinearGradient(
                gradient: Gradient(colors: [Color.purple.opacity(0.1), Color.blue.opacity(0.1)]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .cornerRadius(12)
    }
    
    // MARK: - Quick Start Section
    
    private var quickStartSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Quick Start")
                .font(.headline)
                .fontWeight(.semibold)
            
            if let lastSession = sessionManager.getLastSession() {
                Button(action: {
                    playLastSession(lastSession)
                }) {
                    HStack {
                        Image(systemName: "play.circle.fill")
                            .font(.title2)
                            .foregroundColor(.blue)
                        
                        VStack(alignment: .leading) {
                            Text("Continue Last Session")
                                .font(.subheadline)
                                .fontWeight(.medium)
                            
                            Text(getSessionDescription(lastSession))
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        
                        Spacer()
                        
                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .background(Color(.systemBackground))
                    .cornerRadius(12)
                }
                .buttonStyle(PlainButtonStyle())
            }
            
            // Popular sounds grid
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 12) {
                ForEach(Array(contentData.sleepSounds.prefix(4)), id: \.id) { sound in
                    SoundCard(sound: sound)
                }
            }
        }
    }
    
    // MARK: - Recently Played Section
    
    private var recentlyPlayedSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Recently Played")
                .font(.headline)
                .fontWeight(.semibold)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(sessionManager.recentSessions.prefix(5), id: \.id) { session in
                        RecentSessionCard(session: session)
                    }
                }
                .padding(.horizontal)
            }
        }
    }
    
    // MARK: - Quick Timer Section
    
    private var quickTimerSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Sleep Timer")
                .font(.headline)
                .fontWeight(.semibold)
            
            Button(action: {
                showingTimerPicker = true
            }) {
                HStack {
                    Image(systemName: "timer")
                        .font(.title2)
                        .foregroundColor(.blue)
                    
                    VStack(alignment: .leading) {
                        Text("Set Sleep Timer")
                            .font(.subheadline)
                            .fontWeight(.medium)
                        
                        Text(selectedTimer.displayName)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    
                    Spacer()
                    
                    Image(systemName: "chevron.right")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .padding()
                .background(Color(.systemBackground))
                .cornerRadius(12)
            }
            .buttonStyle(PlainButtonStyle())
        }
    }
    
    // MARK: - Stats Section
    
    private var statsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Your Progress")
                .font(.headline)
                .fontWeight(.semibold)
            
            HStack(spacing: 16) {
                StatCard(
                    title: "Current Streak",
                    value: "\(sessionManager.currentStreak)",
                    subtitle: "days",
                    icon: "flame.fill",
                    color: .red
                )
                
                StatCard(
                    title: "Total Sessions",
                    value: "\(sessionManager.totalSessions)",
                    subtitle: "completed",
                    icon: "checkmark.circle.fill",
                    color: .purple
                )
            }
        }
    }
    
    // MARK: - Helper Methods
    
    private func playLastSession(_ session: AudioSession) {
        audioManager.play(session.content)
    }
    
    private func getSessionDescription(_ session: AudioSession) -> String {
        switch session.content {
        case .sound(let sound):
            return sound.name
        case .story(let story):
            return story.title
        case .meditation(let meditation):
            return meditation.title
        }
    }
}

// MARK: - Supporting Views

struct SoundCard: View {
    let sound: SleepSound
    @EnvironmentObject var audioManager: AudioManager
    
    var body: some View {
        Button(action: {
            audioManager.play(.sound(sound))
        }) {
            VStack(alignment: .leading, spacing: 8) {
                Image(systemName: getSoundIcon(sound.category))
                    .font(.title2)
                    .foregroundColor(.blue)
                
                Text(sound.name)
                    .font(.caption)
                    .fontWeight(.medium)
                    .multilineTextAlignment(.leading)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(Color(.systemBackground))
            .cornerRadius(12)
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    private func getSoundIcon(_ category: SleepSound.SoundCategory) -> String {
        switch category {
        case .nature:
            return "leaf.fill"
        case .ambient:
            return "flame.fill"
        case .noise:
            return "waveform"
        case .music:
            return "music.note"
        }
    }
}

struct RecentSessionCard: View {
    let session: AudioSession
    @EnvironmentObject var audioManager: AudioManager
    
    var body: some View {
        Button(action: {
            audioManager.play(session.content)
        }) {
            VStack(alignment: .leading, spacing: 8) {
                Image(systemName: getSessionIcon(session.content))
                    .font(.title2)
                    .foregroundColor(.blue)
                
                Text(getSessionTitle(session.content))
                    .font(.caption)
                    .fontWeight(.medium)
                    .multilineTextAlignment(.leading)
                
                Text(formatDuration(session.duration))
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
            .frame(width: 120, alignment: .leading)
            .padding()
            .background(Color(.systemBackground))
            .cornerRadius(12)
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    private func getSessionIcon(_ content: AudioSession.SessionContent) -> String {
        switch content {
        case .sound:
            return "waveform"
        case .story:
            return "book.fill"
        case .meditation:
            return "brain.head.profile"
        }
    }
    
    private func getSessionTitle(_ content: AudioSession.SessionContent) -> String {
        switch content {
        case .sound(let sound):
            return sound.name
        case .story(let story):
            return story.title
        case .meditation(let meditation):
            return meditation.title
        }
    }
    
    private func formatDuration(_ duration: TimeInterval) -> String {
        let minutes = Int(duration) / 60
        let seconds = Int(duration) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let subtitle: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: icon)
                    .foregroundColor(color)
                Spacer()
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(value)
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
    }
}

struct TimerPickerView: View {
    @Binding var selectedTimer: SleepTimer
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        NavigationView {
            List {
                ForEach(SleepTimer.allCases, id: \.displayName) { timer in
                    Button(action: {
                        selectedTimer = timer
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        HStack {
                            Text(timer.displayName)
                                .foregroundColor(.primary)
                            Spacer()
                            if timer == selectedTimer {
                                Image(systemName: "checkmark")
                                    .foregroundColor(.blue)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Sleep Timer")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(
                trailing: Button("Done") {
                    presentationMode.wrappedValue.dismiss()
                }
            )
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(AudioManager())
        .environmentObject(SessionManager())
}

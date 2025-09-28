import SwiftUI
import AVFoundation

struct ContentView: View {
    @StateObject private var audioManager = AudioManager()
    @StateObject private var sessionManager = SessionManager()
    
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Safe Space")
                }
                .environmentObject(audioManager)
                .environmentObject(sessionManager)
            
            SoundsView()
                .tabItem {
                    Image(systemName: "waveform")
                    Text("Rainbow Sounds")
                }
                .environmentObject(audioManager)
                .environmentObject(sessionManager)
            
            StoriesView()
                .tabItem {
                    Image(systemName: "book.fill")
                    Text("Pride Stories")
                }
                .environmentObject(audioManager)
                .environmentObject(sessionManager)
            
            MeditateView()
                .tabItem {
                    Image(systemName: "brain.head.profile")
                    Text("Authentic Self")
                }
                .environmentObject(audioManager)
                .environmentObject(sessionManager)
            
            ProfileView()
                .tabItem {
                    Image(systemName: "person.fill")
                    Text("Your Journey")
                }
                .environmentObject(sessionManager)
        }
        .accentColor(.purple)
        .onAppear {
            setupAudioSession()
        }
    }
    
    private func setupAudioSession() {
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default, options: [.allowAirPlay])
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            print("Failed to set up audio session: \(error)")
        }
    }
}

#Preview {
    ContentView()
}

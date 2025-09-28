import Foundation
import AVFoundation
import Combine

class AudioManager: NSObject, ObservableObject {
    @Published var isPlaying = false
    @Published var currentTime: TimeInterval = 0
    @Published var duration: TimeInterval = 0
    @Published var volume: Float = 0.8
    
    private var audioPlayer: AVAudioPlayer?
    private var timer: Timer?
    private var currentSession: AudioSession?
    
    // MARK: - Playback Control
    
    func play(_ content: AudioSession.SessionContent) {
        stop()
        
        let fileName: String
        let duration: TimeInterval
        
        switch content {
        case .sound(let sound):
            fileName = sound.fileName
            duration = sound.duration ?? 0
        case .story(let story):
            fileName = story.fileName
            duration = story.duration
        case .meditation(let meditation):
            fileName = meditation.fileName
            duration = meditation.duration
        }
        
        guard let url = Bundle.main.url(forResource: fileName, withExtension: "mp3") else {
            print("Audio file not found: \(fileName)")
            return
        }
        
        do {
            audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer?.delegate = self
            audioPlayer?.numberOfLoops = -1 // Infinite loop for sleep sounds
            audioPlayer?.volume = volume
            audioPlayer?.play()
            
            self.duration = duration
            self.isPlaying = true
            self.currentTime = 0
            
            startTimer()
            
            // Create session
            currentSession = AudioSession(content: content, startTime: Date())
            
        } catch {
            print("Error playing audio: \(error)")
        }
    }
    
    func pause() {
        audioPlayer?.pause()
        isPlaying = false
        stopTimer()
    }
    
    func resume() {
        audioPlayer?.play()
        isPlaying = true
        startTimer()
    }
    
    func stop() {
        audioPlayer?.stop()
        audioPlayer = nil
        isPlaying = false
        currentTime = 0
        stopTimer()
        
        // End current session
        if var session = currentSession {
            session.endTime = Date()
            currentSession = nil
        }
    }
    
    func setVolume(_ newVolume: Float) {
        volume = max(0, min(1, newVolume))
        audioPlayer?.volume = volume
    }
    
    func seek(to time: TimeInterval) {
        audioPlayer?.currentTime = time
        currentTime = time
    }
    
    // MARK: - Timer Management
    
    private func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            self.currentTime = self.audioPlayer?.currentTime ?? 0
        }
    }
    
    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
    
    // MARK: - Sleep Timer
    
    func setSleepTimer(_ timer: SleepTimer) {
        guard let duration = timer.duration else { return }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + duration) {
            if self.isPlaying {
                self.stop()
            }
        }
    }
}

// MARK: - AVAudioPlayerDelegate

extension AudioManager: AVAudioPlayerDelegate {
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        if flag {
            // For sleep sounds, we loop infinitely, so this shouldn't happen
            // For stories and meditations, we might want to stop or loop
            isPlaying = false
            stopTimer()
        }
    }
    
    func audioPlayerDecodeErrorDidOccur(_ player: AVAudioPlayer, error: Error?) {
        print("Audio decode error: \(error?.localizedDescription ?? "Unknown error")")
        isPlaying = false
        stopTimer()
    }
}

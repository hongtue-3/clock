
import Foundation
import Combine

class StopwatchViewModel: ObservableObject {
    @Published var timeString = "00:00.00"
    private var timer: Timer?
    private var startTime: Date?
    private var elapsedTime: TimeInterval = 0

    @Published var isRunning = false

    var shouldShowDot: Bool {
        let hundredths = Int((elapsedTime * 100).truncatingRemainder(dividingBy: 100))
        return hundredths % 2 == 0
    }

    func startStop() {
        if isRunning {
            timer?.invalidate()
            timer = nil
            isRunning = false
        } else {
            startTime = Date() - elapsedTime
            timer = Timer.scheduledTimer(withTimeInterval: 0.01, repeats: true) { _ in
                self.updateTime()
            }
            RunLoop.current.add(timer!, forMode: .common)
            isRunning = true
        }
    }

    func reset() {
        timer?.invalidate()
        timer = nil
        elapsedTime = 0
        updateTime()
        isRunning = false
    }

    private func updateTime() {
        guard let startTime = startTime else { return }
        elapsedTime = Date().timeIntervalSince(startTime)
        let minutes = Int(elapsedTime) / 60
        let seconds = Int(elapsedTime) % 60
        let hundredths = Int((elapsedTime - floor(elapsedTime)) * 100)
        timeString = String(format: "%02d:%02d.%02d", minutes, seconds, hundredths)
    }
}

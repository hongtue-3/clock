
import SwiftUI

struct ContentView: View {
    @ObservedObject var viewModel = StopwatchViewModel()

    var body: some View {
        VStack {
            Text(viewModel.timeString)
                .font(.system(size: 48, weight: .bold, design: .monospaced))
                .padding()

            HStack {
                Button(action: { viewModel.startStop() }) {
                    Text(viewModel.isRunning ? "Dừng" : "Bắt đầu")
                        .padding()
                }

                Button(action: { viewModel.reset() }) {
                    Text("Đặt lại")
                        .padding()
                }
            }

            if viewModel.shouldShowDot {
                Text("Ấ")
                    .font(.largeTitle)
                    .overlay(Circle().fill(Color.white).frame(width: 2, height: 2).offset(x: 3, y: -10))
            } else {
                Text("Ấ").font(.largeTitle)
            }
        }
    }
}

#Preview {
    ContentView()
}

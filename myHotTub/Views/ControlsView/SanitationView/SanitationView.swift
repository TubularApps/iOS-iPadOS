
import SwiftUI

struct SanitationView: View {
	@Environment(ContentManager.self) var contentManager

	var body: some View {
		Section(header: Text("Sanitation")) {
			HStack {
				Text("Chlorine Last Added:")
				Spacer()
				timeText(for: contentManager.times.cltime)
			}
			HStack {
				Text("Filter Last Changed:")
				Spacer()
				timeText(for: contentManager.times.frep)
			}
			HStack {
				Text("Filter Last Rinsed:")
				Spacer()
				timeText(for: contentManager.times.frin)
			}
		}
	}
	
	@ViewBuilder
	private func timeText(for days: Int) -> some View {
		if !contentManager.connectionMonitor.isConnected {
			Text("---")
		} else {
			switch days {
			case ..<1:
				Text("Today")
			case 1:
				Text("Yesterday")
			case 2..<20000:
				Text("\(days) Days Ago")
			case 20000...:
				Text("Never")
			default:
				Text("Unknown")
			}
		}
	}
}

#Preview {
	let contentManager = ContentManager()
	
    SanitationView()
		.environment(contentManager)
}


import SwiftUI

struct ReadyInList: View {
	@Environment(ContentManager.self) var contentManager

	var body: some View {
		Section {
			HStack {
				Text("Ready In: ")
				Spacer()
				readyInText
			}
		}
	}
	
	@ViewBuilder
	private var readyInText: some View {
		if !contentManager.connectionMonitor.isConnected {
			Text("---")
		} else {
			switch contentManager.times.rs {
			case "Ready":
				Text("Now")
			case "Not Ready":
				Text(contentManager.times.t2r)
			case "Never":
				switch (contentManager.states.grn, contentManager.states.red) {
				case (0, 0):
					if contentManager.states.tmp < contentManager.states.tgt {
						Text("Enable heater to view")
					} else {
						Text("Now")
					}
				case (1, 0):
					Text("Now")
				case (0, 1):
					Text(contentManager.times.t2r)
				default:
					Text("---")
				}
			default:
				Text("---")
			}
		}
	}
}

#Preview {
	let contentManager = ContentManager()
	
    ReadyInList()
		.environment(contentManager)
}


import SwiftUI

struct ControlsView: View {
	@Environment(ContentManager.self) var contentManager
	
	var body: some View {
		NavigationStack {
			if !contentManager.connectionMonitor.isConnected && contentManager.connectionMonitor.connectionAttempt >= 3 {
				ConnectionUnavailable()
				
			} else {
				GeometryReader { geometry in
					List {
						ControlButtonsView(availableSize: geometry.size)
						ReadyInList()
						SanitationView()
					}
					.navigationTitle("Controls")
					.toolbarTitleDisplayMode(.inlineLarge)
					.toolbar {
						ToolbarItem(placement: .topBarTrailing) {
							SignalStrengthButton()
						}
					}
					.refreshable {
						await contentManager.forceReconnectionV2()
					}
				}
			}
		}
	}
}

#Preview {
	let contentManager = ContentManager()
	
    ControlsView()
		.environment(contentManager)
}

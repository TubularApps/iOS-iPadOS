
import SwiftUI

struct ContentView: View {
	@Environment(ContentManager.self) var contentManager
	
    var body: some View {
		TabView {
			ControlsView()
				.tabItem {Label("Controls", systemImage: "switch.2")}
			ScheduleView()
				.tabItem {Label("Schedules", systemImage: "calendar")}
			SettingsView()
				.tabItem {Label("Settings", systemImage: "gear")}
		}
		.onAppear {
			contentManager.establishWebSocketConnectionV2()
		}
		.dynamicTypeSize(...DynamicTypeSize.xLarge)
	}
}

#Preview {
	let contentManager = ContentManager()
	
    ContentView()
		.environment(contentManager)
}

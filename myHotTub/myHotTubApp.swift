
import SwiftUI

@main
struct myHotTubApp: App {
	@AppStorage("appearanceMode") private var appearanceMode: AppearanceMode = .system
	
	let contentManager    = ContentManager()
	let connectionManager = ConnectionManager()
	
    var body: some Scene {
        WindowGroup {
            ContentView()
				.environment(contentManager)
				.environment(connectionManager)
				.preferredColorScheme(appearanceMode.colorScheme)
        }
    }
}

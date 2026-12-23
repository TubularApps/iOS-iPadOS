
import SwiftUI

struct ConnectionUnavailable: View {
	@Environment(ContentManager.self) var contentManager
	
    var body: some View {
		VStack(spacing: 20) {
			Image(systemName: "wifi.exclamationmark")
				.font(.system(size: 48))
				.foregroundStyle(.red)
			
			Text("Connection Unavailable")
				.font(.title2)
				.fontWeight(.semibold)
			
			Text("We couldn’t connect to your ESP8266 module. Please check your Wi-Fi setup and ensure the module is powered on.")
				.font(.body)
				.foregroundStyle(.secondary)
				.multilineTextAlignment(.center)
				.padding(.horizontal)
			
			Button("Retry") {
				Task {
					await contentManager.forceReconnectionV2()
				}
			}
			.buttonStyle(.borderedProminent)
		}
		.frame(maxWidth: .infinity, maxHeight: .infinity)
		.background(Color(.systemBackground))
		.navigationTitle("Connection Error")
		.navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
	let contentManager = ContentManager()
	
    ConnectionUnavailable()
		.environment(contentManager)
}

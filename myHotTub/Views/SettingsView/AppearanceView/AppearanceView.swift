
import SwiftUI

struct AppearanceView: View {
	@AppStorage("appearanceMode") private var appearanceMode: AppearanceMode = .system
	
	@Environment(ContentManager.self) var contentManager
	
	var body: some View {
		NavigationStack {
			List {
				Section {
					Picker("Appearance", selection: $appearanceMode) {
						ForEach(AppearanceMode.allCases) { mode in
							switch mode {
							case .system:
								Text("System").tag(mode)
							case .light:
								Text("Light").tag(mode)
							case .dark:
								Text("Dark").tag(mode)
							}
						}
					}
					.pickerStyle(.menu)

					Picker("Temperature Unit", selection: Binding(
						get: { contentManager.states.unt ?? 0 },
						set: { newValue in
							contentManager.sendCommandV1(
								webSocketTask: contentManager.webSocketTask,
								cmd: "toggleUnit",
								value: newValue
							)
						}
					)) {
						Text("Fahrenheit").tag(0)
						Text("Celsius").tag(1)
					}
					.pickerStyle(.menu)
				}
			}
			.navigationTitle("Appearance")
			.navigationBarTitleDisplayMode(.inline)
		}
	}
}

#Preview {
	let contentManager = ContentManager()
	
	AppearanceView()
		.environment(contentManager)
}

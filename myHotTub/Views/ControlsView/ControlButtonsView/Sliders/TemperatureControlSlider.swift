
import SwiftUI
import LiteSlider

struct TemperatureControlSlider: View {
	@Environment(ContentManager.self) var contentManager
	
	@State private var sliderValue: Double = 0
	@State private var isDragging: Bool    = false
	
	var temperatureScale: (minimum: Double, maximum: Double) {
		guard contentManager.connectionMonitor.isConnected else {
			return (20, 40)
		}
		
		switch (contentManager.states.unt) {
		case (0): return (68, 104)
		case (1): return (20, 40)
		default: return (20, 40)
		}
	}
	
	var body: some View {
		let thumbView: (Bool) -> some View = { isDragging in
			Text("\(Int(sliderValue))°")
				.font(.system(size: isDragging ? 40 : 32))
				.padding([.vertical], 30)
				.foregroundStyle(.black)
		}
		
		LiteSlider(
			value: $sliderValue,
			in: temperatureScale.minimum...temperatureScale.maximum,
			step: 1,
			thumbView: thumbView
		)
		.sliderTrackColor(.gray.opacity(0.5))
		.sliderProgressColor(.white)
		.sensoryFeedback(.selection, trigger: Int(sliderValue))
		.onAppear {
			sliderValue = Double(contentManager.states.tgt)
		}
		.onChange(of: contentManager.states.tgt) { oldValue, newValue in
			if !isDragging {
				sliderValue = Double(newValue)
			}
		}
		.onSliderDragEnded {
			let newTarget = Int(sliderValue)
			contentManager.sendCommandV1(
				webSocketTask: contentManager.webSocketTask,
				cmd: "setTarget",
				value: newTarget
			)
		}
	}
}

#Preview {
	let contentManager = ContentManager()
	
	TemperatureControlSlider()
		.environment(contentManager)
}


import SwiftUI

struct TemperatureControlSheet: View {
	@Environment(ContentManager.self) var contentManager
	@Environment(\.dismiss) private var dismiss
	
	@State private var showScheduleView: Bool = false
	
	var heaterState: (icon: String, description: String, color: Color, ready: String) {
		guard contentManager.connectionMonitor.isConnected else {
			return ("antenna.radiowaves.left.and.right.slash", "--", .gray, "Not Connected")
		}
	
		switch (contentManager.states.pwr, contentManager.states.flt, contentManager.states.grn, contentManager.states.red) {
		case (0, _, _, _): return ("power", "OFF", .gray, "Enable heater to view the estimate")
		case (1, 0, _, _): return ("power", "Filter Off", .gray, "Enable heater to view the estimate")
		case (1, 1, 0, 0):
			if (contentManager.states.tmp < contentManager.states.tgt) {
				return ("arrow.trianglehead.2.counterclockwise", "Filter On", .blue, "Enable heater to view the estimate")
			} else {
				return ("arrow.trianglehead.2.counterclockwise", "Filter On", .blue, "Now")
			}
		case (1, 1, 1, 0): return ("heat.waves", "Heating - Inactive", .green, "Now")
		case (1, 1, 0, 1): return ("heat.waves", "Heating - Active", .orange, "\(contentManager.times.t2r)")
		default: return ("exclamationmark.circle", "---", .gray, "Unknown")
		}
	}
	
	var temperature: (water: Int, ambient: Int) {
		guard contentManager.connectionMonitor.isConnected else {
			return (0, 0)
		}
		
		switch (contentManager.states.unt) {
		case (0): return (contentManager.states.tmpf, contentManager.states.ambf)
		case (1): return (contentManager.states.tmpc, contentManager.states.ambc)
		default: return (contentManager.states.tmp, contentManager.states.amb)
		}
	}
	
	var heaterButtonState: (icon: String, color: Color, toggle: Bool) {
		guard contentManager.connectionMonitor.isConnected else {
			return ("power.circle.fill", .yellow, false)
		}
		
		switch (contentManager.states.grn, contentManager.states.red) {
		case (0, 0): return ("power.circle.fill", .white, true)
		case (1, 0): return ("power.circle.fill", .white, false)
		case (0, 1): return ("power.circle.fill", .white, false)
		default: return ("power.circle.fill", .yellow, false)
		}
	}
	
    var body: some View {
		NavigationStack {
			VStack {
				HStack {
					let currentTemperature = Text("\(temperature.water)°")
						.fontWeight(.bold)
					Text("Temperature \(currentTemperature)")
					
					let ambientTemperature = Text("\(temperature.ambient)°")
						.fontWeight(.bold)
					Text("Ambient \(ambientTemperature)")
				}
				.foregroundColor(.white)
				
				HStack {
					heaterStateDescriptionText
				}
				.font(.largeTitle)
				.foregroundColor(.white)
				
				TemperatureControlSlider()
				
				Button {
					contentManager.sendCommandV1(webSocketTask: contentManager.webSocketTask, cmd: "toggleHeater", value: heaterButtonState.toggle)
				} label: {
					Image(systemName: heaterButtonState.icon)
						.font(.custom("System", size: 70, relativeTo: .title))
						.foregroundStyle(heaterButtonState.color)
				}
				
				Spacer()
				
				readyInText
					.foregroundColor(.white)
					.multilineTextAlignment(.center)
					.frame(maxWidth: .infinity, alignment: .center)
					.padding(.all, 20)
			}
			.frame(maxWidth: .infinity, maxHeight: .infinity)
			.toolbar {
				ToolbarItemGroup(placement: .cancellationAction) {
					Button {
						dismiss()
					} label: {
						Image(systemName: "xmark")
							.fontWeight(.medium)
							.foregroundColor(.white)
					}
				}
				ToolbarItem(placement: .principal) {
					Text("Hot Tub")
						.foregroundColor(.white)
				}
			}
			.background(
				LinearGradient(
					gradient: Gradient(colors: [
						heaterState.color.opacity(0.9),
						heaterState.color
					]),
					startPoint: .top,
					endPoint: .bottom
				)
			)
		}
    }
	
	@ViewBuilder
	private var heaterStateDescriptionText: some View {
		if !contentManager.connectionMonitor.isConnected {
			Text("--")
		} else {
			switch (contentManager.states.pwr, contentManager.states.flt, contentManager.states.grn, contentManager.states.red) {
			case (0, _, _, _):
				Text("OFF")
			case (1, 0, _, _):
				Text("Filter Off")
			case (1, 1, 0, 0):
				Text("Filter On")
			case (1, 1, 1, 0):
				Text("Heating - Inactive")
			case (1, 1, 0, 1):
				Text("Heating - Active")
			default:
				Text("---")
			}
		}
	}
	
	@ViewBuilder
	private var readyInText: some View {
		if !contentManager.connectionMonitor.isConnected {
			Text("Ready In: Not Connected")
		} else {
			switch (contentManager.states.pwr, contentManager.states.flt, contentManager.states.grn, contentManager.states.red) {
			case (0, _, _, _):
				Text("Ready In: Enable heater to view the estimate")
			case (1, 0, _, _):
				Text("Ready In: Enable heater to view the estimate")
			case (1, 1, 0, 0):
				if contentManager.states.tmp < contentManager.states.tgt {
					Text("Ready In: Enable heater to view the estimate")
				} else {
					Text("Ready In: Now")
				}
			case (1, 1, 1, 0):
				Text("Ready In: Now")
			case (1, 1, 0, 1):
				Text("Ready In: \(contentManager.times.t2r)")
			default:
				Text("Ready In: Unknown")
			}
		}
	}
}

#Preview {
	let contentManager = ContentManager()
	
    TemperatureControlSheet()
		.environment(contentManager)
}

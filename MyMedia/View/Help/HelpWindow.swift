//
// Copyright © 2026 MyMedia.
// Licensed under the MIT License.
//

import AwesomeSwiftyComponents
import MarkdownEngine
import SwiftUI

public struct RemoteImageProvider: EmbeddedImageProvider {
	public init() {}

	public func image(for reference: EmbeddedImageRequest) -> NSImage? {
		guard let url = URL(string: reference.name) else { return nil }
		guard let data = try? Data(contentsOf: url) else { return nil }
		return NSImage(data: data)
	}

	public func fingerprint() -> AnyHashable { "remote-images" }
}

enum HelpWindowType: Codable {
	case changelog
//	case wiki

	public var url: URL {
		switch self {
			case .changelog:
				#if DEBUG
				return URL(string: "https://raw.githubusercontent.com/photangralenphie/MyMedia/refs/heads/main/CHANGELOG.md")!
				#else
				return URL(string: "https://raw.githubusercontent.com/photangralenphie/MyMedia/refs/tags/v\(MyMediaApp.version)/CHANGELOG.md")!
				#endif
		}
	}
}

struct HelpWindow: Scene {

	@State private var text: String?
	@State private var networkUnreachable = false

	private var fontName: String {
		let fontsToCheck = ["NewYork-Regular", "PTSerif-Regular", "TimesNewRomanPSMT"]

		for font in fontsToCheck where NSFontManager.shared.availableFonts.contains(font) {
			return font
		}

		return "SF Pro"
	}

	let styling = MarkdownEditorConfiguration(
		theme: MarkdownEditorTheme(link: NSColor.controlAccentColor),
		services: MarkdownEditorServices(images: RemoteImageProvider()),
		overscroll: OverscrollPolicy(percent: 0),
		textInsets: TextInsets(horizontal: 20)
	)

	var body: some Scene {
		WindowGroup(for: HelpWindowType.self) { helpWindowType in
			if let text {
				NativeTextViewWrapper(text: .constant(text), configuration: styling, fontName: fontName, isEditable: false)
			} else if networkUnreachable {
				ContentUnavailableView {
				Label("Network Error", systemImage: "wifi.exclamationmark")
				} description: {
					Text("Check your internet connection.")
				} actions: {
					Button("Retry") {
						text = nil
						Task { await fetchData(helpWindowType: helpWindowType.wrappedValue) }
					}
				}
			} else {
				ProgressView()
					.task { await fetchData(helpWindowType: helpWindowType.wrappedValue) }
			}
		}
		.defaultSize(width: 700, height: 600)
		.windowStyle(.hiddenTitleBar)
		.commandsRemoved()
		.defaultLaunchBehavior(.suppressed)
	}

	private func fetchData(helpWindowType: HelpWindowType?) async {
		guard let url = helpWindowType?.url else { return }

		do {
			let request = URLRequest(url: url, timeoutInterval: 15)
			let (data, _) = try await URLSession.shared.data(for: request)
			text = String(bytes: data, encoding: String.Encoding.utf8)
		} catch URLError.timedOut, URLError.notConnectedToInternet, URLError.networkConnectionLost {
			networkUnreachable = true
		} catch {
			text = String(localized: "Error fetching changelog: ") + error.localizedDescription
		}
	}
}

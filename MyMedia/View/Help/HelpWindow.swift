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
				return URL(string: "https://raw.githubusercontent.com/photangralenphie/MyMedia/refs/heads/main/changelog/CHANGELOG.md")!
				#else
				return URL(string: "https://raw.githubusercontent.com/photangralenphie/MyMedia/refs/tags/v\(MyMediaApp.version)/changelog/CHANGELOG.md")!
				#endif
		}
	}
}

struct HelpWindow: Scene {

	@State private var text: String?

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
			} else {
				ProgressView()
					.task {
						if let url = helpWindowType.wrappedValue?.url {
							await fetchData(from: url)
						}
					}
			}
		}
		.defaultSize(width: 700, height: 600)
		.windowStyle(.hiddenTitleBar)
		.commandsRemoved()
		.defaultLaunchBehavior(.suppressed)
	}

	private func fetchData(from url: URL) async {
		do {
			let (data, _) = try await URLSession.shared.data(from: url)
			text = String(bytes: data, encoding: String.Encoding.utf8)
		} catch {
			print(error)
		}
	}
}

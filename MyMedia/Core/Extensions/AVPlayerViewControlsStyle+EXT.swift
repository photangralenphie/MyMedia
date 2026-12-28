//
// Copyright © 2026 MyMedia.
// Licensed under the MIT License.
//

import AVKit

extension AVPlayerViewControlsStyle {
	var name: String {
		switch self {
			case .inline: String(localized: "Inline")
			case .minimal: String(localized: "Minimal")
			case .floating: String(localized: "Floating")
			default: ""
		}
	}

	static var userSelectableStyles: [AVPlayerViewControlsStyle] {
		[.floating, .inline, .minimal]
	}
}

//
// Copyright © 2026 MyMedia.
// Licensed under the MIT License.
//

import AVKit
import SwiftUI

extension AVPlayerViewControlsStyle {
	var name: LocalizedStringKey {
		switch self {
			case .inline: "Inline"
			case .minimal: "Minimal"
			case .floating: "Floating"
			default: ""
		}
	}

	static var userSelectableStyles: [AVPlayerViewControlsStyle] {
		[.floating, .inline, .minimal]
	}
}

//
// Copyright © 2026 MyMedia.
// Licensed under the MIT License.
//

import Foundation

extension MyMediaApp {
	nonisolated	public static var version: String {
		Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? ""
	}
}

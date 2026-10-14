//
// Copyright © 2026 MyMedia.
// Licensed under the MIT License.
//

import SwiftUI

extension GridView {
	public static let gridSpacing: CGFloat = 20

	static func gridItems(for artworkAspectRatio: ArtworkAspectRatio) -> [GridItem] {
		[GridItem(.adaptive(minimum: artworkAspectRatio.gridMinArtworkWidth, maximum: artworkAspectRatio.gridMaxArtworkWidth), spacing: Self.gridSpacing, alignment: .top)]
	}
}

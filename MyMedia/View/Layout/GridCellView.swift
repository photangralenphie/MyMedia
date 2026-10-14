//
// Copyright © 2026 MyMedia.
// Licensed under the MIT License.
//

import SwiftUI

struct GridCellView: View {

	let artwork: Data?
	let artworkSubtitle: String

	let title: String
	let subtitle: String?

	@AppStorage(PreferenceKeys.artworkAspectRatio) private var artworkAspectRatio: ArtworkAspectRatio = .horizontal
	@State private var height: Double = 0

    var body: some View {
		VStack(alignment: .leading) {
			GeometryReader { geometry in
				let scale = geometry.size.width / artworkAspectRatio.width
				ArtworkView(imageData: artwork, title: title, subtitle: artworkSubtitle, aspectRatio: artworkAspectRatio, scale: scale)
					.onChange(of: geometry.size.width, initial: true) {
						height = geometry.size.width / artworkAspectRatio.aspectRatio
					}
			}
			.frame(height: height)

			Text("\(title) \(artworkSubtitle)")

			if let subtitle {
				Text(subtitle)
					.textCase(.uppercase)
					.font(.caption)
					.foregroundStyle(.secondary)
			}
		}
    }
}

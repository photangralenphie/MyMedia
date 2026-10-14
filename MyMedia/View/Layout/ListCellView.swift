//
// Copyright © 2026 MyMedia.
// Licensed under the MIT License.
//

import SwiftUI

struct ListCellView: View {

	let artwork: Data?
	let artworkSubtitle: String

	let title: String
	let subtitle: String?

	@State private var height: Double = 0
	@AppStorage(PreferenceKeys.artworkAspectRatio) private var artworkAspectRatio: ArtworkAspectRatio = .horizontal

	var body: some View {
		HStack {
			ArtworkView(imageData: artwork, title: title, subtitle: artworkSubtitle, aspectRatio: artworkAspectRatio, scale: 0.6)

			VStack(alignment: .leading) {

				Text(title)
					.font(.title2)
					.bold()
					.padding(.bottom, 1)

				Text(artworkSubtitle)
					.font(.title3)
					.padding(.bottom, 2)

				if let subtitle {
					Text(subtitle)
						.textCase(.uppercase)
						.foregroundStyle(.secondary)
				}
			}
			Spacer()
		}
	}
}

//
// Copyright © 2026 MyMedia.
// Licensed under the MIT License.
//

import SwiftUI

struct MediaItemDraggableModifier: ViewModifier {
	let mediaItem: any MediaItem

	private let scale: CGFloat = 0.4

	@AppStorage(PreferenceKeys.artworkAspectRatio) private var artworkAspectRatio: ArtworkAspectRatio = .horizontal

	func body(content: Content) -> some View {
		let cornerRadius = artworkAspectRatio.cornerRadius(scale)

		content
			.draggable(mediaItem.id.uuidString) {
				let dragPreview = VStack(alignment: .leading) {
					ArtworkView(imageData: mediaItem.artwork, title: mediaItem.title, subtitle: "", aspectRatio: artworkAspectRatio, scale: scale)
					Text(verbatim: "\(mediaItem.title) - (\(String(mediaItem.year)))")
				}
				.padding(5)

				if #available(macOS 26.0, *) {
					dragPreview
						.glassEffect(in: .rect(cornerRadius: cornerRadius, style: .continuous))
						.clipShape(.rect(cornerRadius: cornerRadius, style: .continuous))
				} else {
					dragPreview
						.background(Material.regular)
						.clipShape(.rect(cornerRadius: cornerRadius, style: .continuous))
				}
			}
	}
}

extension View {
	func mediaItemDraggable(mediaItem: any MediaItem) -> some View {
		self.modifier(MediaItemDraggableModifier(mediaItem: mediaItem))
	}
}

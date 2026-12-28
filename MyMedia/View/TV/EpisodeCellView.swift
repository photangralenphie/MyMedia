//
// Copyright © 2026 MyMedia.
// Licensed under the MIT License.
//

import SwiftUI

fileprivate let ARTWORK_HEIGHT: CGFloat = 80
fileprivate let ARTWORK_CORNER_RADIUS: CGFloat = 10

struct EpisodeCellView: View {

	let episode: Episode

	@AppStorage(PreferenceKeys.playButtonInArtwork) private var playButtonInArtwork: Bool = true
	@AppStorage(PreferenceKeys.artworkAspectRatio) private var artworkAspectRatio: ArtworkAspectRatio = .horizontal

    var body: some View {
		NavigationLink {
			EpisodeDetailView(episode: episode)
		} label: {
			HStack(alignment: .center) {
				if let imageData = episode.artwork, let nsImageFromData = NSImage(data: imageData) {
					let episodeImage = Image(nsImage: nsImageFromData)
						.resizable()
						.scaledToFit()
						.frame(height: ARTWORK_HEIGHT)
						.clipShape(.rect(cornerRadius: ARTWORK_CORNER_RADIUS, style: .continuous))
						.overlay {
							if playButtonInArtwork {
								let width = (ARTWORK_HEIGHT / nsImageFromData.size.height) * nsImageFromData.size.width
								PlayButtonOverlayView(mediaItem: episode, width: width, height: ARTWORK_HEIGHT, cornerRadius: ARTWORK_CORNER_RADIUS)
							}
						}

					if #available(macOS 26.0, *) {
						episodeImage
							.glassEffect(in: .rect(cornerRadius: 10, style: .continuous))
					} else {
						episodeImage
					}
				}

				VStack(alignment: .leading, spacing: 5) {
					Text("Episode \(episode.episode)")
						.textCase(.uppercase)
						.bold()
						.foregroundStyle(.secondary)
						.font(.body)
					Text(episode.title)
						.font(.title2)
					Text(episode.episodeShortDescription ?? "")
						.lineLimit(2)
						.font(.body.leading(.loose))
						.foregroundStyle(.secondary)
				}
				.padding(.leading)

				Spacer()

				Text(MetadataUtil.formatRuntime(minutes: episode.durationMinutes))

				if !playButtonInArtwork {
					PlayButton(mediaItem: episode)
				}
			}
			.padding(.vertical, 5)
			.contextMenu {
				MediaItemActionsView(mediaItem: episode, applyShortcuts: false) {}
			}
		}
    }
}

//
// Copyright © 2025 MyMedia.
// Licensed under the MIT License.
//

import SwiftUI

struct PlayButtonOverlayView: View {

	public let mediaItem: any MediaItem

	public let width: CGFloat
	public let height: CGFloat
	public let cornerRadius: CGFloat

	@State private var showPlayButton: Bool = false

	public var progressWidth: CGFloat {
		var progress: CGFloat = 0
		switch mediaItem {
			case let tvShow as TvShow:
				let watched = tvShow.episodes.filter(\.isWatched)
				let numEpisodes = tvShow.episodes.count
				progress = CGFloat(watched.count) / CGFloat(numEpisodes)
			case let movie as Movie:
				progress = CGFloat(movie.progressMinutes) / CGFloat(movie.durationMinutes)
			case let episode as Episode:
				progress = CGFloat(episode.progressMinutes) / CGFloat(episode.durationMinutes)
			default: break
		}

		guard progress > 0 else { return 0 }

		return width * progress
	}

	init(mediaItem: any MediaItem, width: CGFloat, height: CGFloat, scale: CGFloat) {
		self.mediaItem = mediaItem
		self.width = width * scale
		self.height = height * scale
		self.cornerRadius = LayoutConstants.cornerRadius * (width / LayoutConstants.defaultArtworkWidth) * scale
	}

	init(mediaItem: any MediaItem, aspectRatio: ArtworkAspectRatio, scale: CGFloat = 1.0) {
		self.mediaItem = mediaItem
		self.width = aspectRatio.width(scale)
		self.height = aspectRatio.height(scale)
		self.cornerRadius = aspectRatio.cornerRadius(scale)
	}

	private let progressBarHeight: CGFloat = 5

    var body: some View {
		RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
			.foregroundStyle(Color.clear)
			.onHover(perform: showButton)
			.frame(width: width, height: height)
			.overlay {
				VStack(alignment: .leading, spacing: 0) {
					Rectangle()
						.foregroundStyle(Color.clear)
						.frame(width: width, height: height - progressBarHeight)
					Rectangle()
						.foregroundStyle(Color.accentColor)
						.frame(width: progressWidth, height: progressBarHeight)
				}
				.clipShape(.rect(cornerRadius: cornerRadius, style: .continuous))
				.onHover(perform: showButton)
			}
			.overlay(alignment: .center) {
				if showPlayButton {
					PlayButton(mediaItem: mediaItem)
						.onHover(perform: showButton)
				}
			}
    }

	private func showButton(show: Bool) {
		withAnimation {
			showPlayButton = show
		}
	}
}

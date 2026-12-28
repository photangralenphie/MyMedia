//
// Copyright © 2026 MyMedia.
// Licensed under the MIT License.
//

import AVKit
import SwiftUI

struct TvShowDetailView: View {

	let tvShow: TvShow
	private let titleAndData: String
	private let episodes: [[Episode]]

	@AppStorage(PreferenceKeys.playButtonInArtwork) private var playButtonInArtwork: Bool = true
	@AppStorage(PreferenceKeys.artworkAspectRatio) private var artworkAspectRatio: ArtworkAspectRatio = .horizontal

	init(tvShow: TvShow) {
		self.tvShow = tvShow
		self.titleAndData = "\(tvShow.title) (\(String(tvShow.year)))"

		let groupedEpisodes = Dictionary(grouping: tvShow.episodes) { $0.season }
		self.episodes = groupedEpisodes.values
			.map { $0.sorted { $0.episode < $1.episode } }
			.sorted { $0.first!.season < $1.first!.season }
	}

    var body: some View {

		List {
			VStack(alignment: .leading, spacing: 20) {
				HStack(alignment: .bottom, spacing: 20) {
					ArtworkView(imageData: tvShow.artwork, title: tvShow.title, subtitle: "(\(String(tvShow.year)))", aspectRatio: artworkAspectRatio)
						.overlay { if playButtonInArtwork { PlayButtonOverlayView(mediaItem: tvShow, aspectRatio: artworkAspectRatio) } }
					VStack(alignment: .leading, spacing: 5) {
						Text(tvShow.title)
							.font(.largeTitle)
							.bold()

						Group {
							Text(String(tvShow.year))

							Text("\(episodes.count) Season")
								.textCase(.uppercase)
								.bold()

							Text(tvShow.networks.joined(separator: ", "))

							if !tvShow.genre.isEmpty {
								Text(tvShow.genre.joined(separator: ", "))
							}
						}
						.foregroundStyle(.secondary)
					}

					Spacer()

					if !playButtonInArtwork {
						PlayButton(mediaItem: tvShow)
							.keyboardShortcut("p", modifiers: .command)
					}
				}

				if let description = MetadataUtil.getDescription(mediaItem: tvShow) {
					Text(description)
						.font(.body.leading(.loose))
						.foregroundStyle(.secondary)
				}
			}
			.listRowSeparator(.hidden)

			ForEach(episodes, id: \.first?.season) { season in
				Section {
					ForEach(season, id: \.id) { episode in
						EpisodeCellView(episode: episode)
					}
				} header: {
					Text("Season \(String(season.first!.season))")
						.font(.title2)
						.foregroundStyle(Color.primary)
						.bold()
				}
			}
		}
		.toolbar {
			Menu("Actions", systemImage: "ellipsis.circle") {
				MediaItemActionsView(mediaItem: tvShow, applyShortcuts: true, onDelete: popNavigation)
			}
		}
		.navigationTitle(titleAndData)
    }

	func popNavigation() {
		let dismiss = Environment(\.dismiss).wrappedValue
		dismiss()
	}
}

//
// Copyright © 2025 MyMedia.
// Licensed under the MIT License.
//

import OrderedCollections
import SwiftUI

struct GridView: View {

	let useSections: Bool
	let groupedMediaItems: OrderedDictionary<String, [any MediaItem]>
	let filteredMediaItems: [any MediaItem]

	@AppStorage(PreferenceKeys.artworkAspectRatio) private var artworkAspectRatio: ArtworkAspectRatio = .horizontal

    var body: some View {
		LazyVGrid(columns: Self.gridItems(for: artworkAspectRatio), pinnedViews: [.sectionHeaders]) {
			if useSections {
				ForEach(Array(groupedMediaItems.keys), id: \.self) { section in
					Section {
						ForEach(groupedMediaItems[section] ?? [], id: \.id) { mediaItem in
							LayoutCellView(mediaItem: mediaItem, layout: .grid)
						}
					} header: {
						LayoutSectionHeader(section: section)
					}
				}
			} else {
				ForEach(filteredMediaItems, id: \.id) { mediaItem in
					LayoutCellView(mediaItem: mediaItem, layout: .grid)
				}
			}
		}
		.padding(.horizontal, Self.gridSpacing)
    }
}

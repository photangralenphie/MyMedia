//
// Copyright © 2026 MyMedia.
// Licensed under the MIT License.
//

import SwiftData
import SwiftUI

struct SearchForCreditsView: View {

	init(preview: Bool = false) {
		self.preview = preview
	}

	public let preview: Bool

    @Environment(SearchVm.self) private var searchVm
	@Query(sort: \Person.name) private var people: [Person]

	@AppStorage(PreferenceKeys.artworkAspectRatio) private var artworkAspectRatio: ArtworkAspectRatio = .horizontal

    var body: some View {
		let filteredPeople = people.filter { searchVm.matchesQuery($0.name) }
		let displayedPeople = preview ? Array(filteredPeople.prefix(LayoutConstants.numPreviewSearchResults)) : filteredPeople

		if !displayedPeople.isEmpty {
			ForEach(displayedPeople) { person in
                VStack(alignment: .leading) {
					Text(SearchVm.highlightResult(person.name, matching: searchVm.searchText))
                        .bold()
                    Text(person.roles.joined(separator: ", "))
                        .font(.caption)

					NavigationLink {
						PersonView(person: person)
					} label: {
						SearchForCreditsViewOverflowHiddenRow(spacing: 10) {
							ForEach(person.creditedIn, id: \.id) { mediaItem in
								VStack(alignment: .leading) {
									ArtworkView(imageData: mediaItem.artwork, title: mediaItem.title, subtitle: "(\(String(mediaItem.year)))", aspectRatio: artworkAspectRatio, scale: 0.3)
									Text(mediaItem.title)
								}
							}
						} overflow: { count in
							Text(verbatim: "+ \(count)")
						}
					}

                    Divider()
                }
			}

			SearchShowAllButton(searchScope: .credits, preview: preview, filteredResults: displayedPeople)
        } else {
			NoSearchResultsView(preview: preview)
        }
    }
}

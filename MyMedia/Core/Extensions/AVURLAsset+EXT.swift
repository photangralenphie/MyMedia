//
// Copyright © 2026 MyMedia.
// Licensed under the MIT License.
//

import AVFoundation

extension AVURLAsset {
	func getAudioLanguages() async throws -> [String] {
		let tracks = try await self.loadTracks(withMediaType: .audio)
		var languages: [String] = []

		for track in tracks {
			if let code = try await track.load(.languageCode) {
				languages.append(code)
			}
		}

		return languages
	}

	func getRuntimeMinutes() async throws -> Int {
		let durationInSeconds = await CMTimeGetSeconds(try self.load(.duration))
		return Int(durationInSeconds / 60)
	}}

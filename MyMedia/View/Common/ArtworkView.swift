//
// Copyright © 2025 MyMedia.
// Licensed under the MIT License.
//

import AwesomeSwiftyComponents
import SwiftUI

struct ArtworkView: View {

	private let imageData: Data?
	private let title: String
	private let subtitle: String
	private let cornerRadius: CGFloat
	private let size: CGSize

	init(imageData: Data?, title: String, subtitle: String, aspectRatio: ArtworkAspectRatio, scale: CGFloat = 1.0) {
		self.imageData = imageData
		self.title = title
		self.subtitle = subtitle
		self.size = aspectRatio.size(scale)
		self.cornerRadius = aspectRatio.cornerRadius(scale)
	}

	var body: some View {
		if let imageData, let nsImageFromData = NSImage(data: imageData) {
			let mainImage = Image(nsImage: nsImageFromData)
				.resizable()
				.scaledToFit()
				.frame(width: size.width, height: size.height)

			let backgroundImage = Image(nsImage: nsImageFromData)
				.resizable()
				.scaledToFill()
				.frame(width: size.width, height: size.height)

			ZStack {
				if #available(macOS 26.0, *) {
					backgroundImage
					mainImage
						.glassEffect(in: .rect(cornerRadius: cornerRadius, style: .continuous))
				} else {
					backgroundImage
						.overlay(.ultraThinMaterial)
					mainImage
				}
			}
			.clipShape(.rect(cornerRadius: cornerRadius, style: .continuous))
		} else {
			Color.accentColor
				.frame(width: size.width, height: size.height)
				.clipShape(.rect(cornerRadius: cornerRadius, style: .continuous))
				.overlay(alignment: .center) {
					VStack {
						Text(LocalizedStringKey(title))
							.font(.largeTitle)
							.bold()
						Text(LocalizedStringKey(subtitle))
							.font(.title)
					}
				}
		}
	}
}

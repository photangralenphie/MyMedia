//
// Copyright © 2026 MyMedia.
// Licensed under the MIT License.
//

import Observation
import SwiftUI

@MainActor
@Observable
class CommandResource {

	/// use CommandResource in Environment in view if available.
	public static let shared = CommandResource()
	private init() { }

	// Importing
	public var showFileImporter: Bool = false
	public var showDirectoryImporter: Bool = false

	// Collections
	public var collectionEditVm: CollectionEditVm?

	// TV Shows
	public var tvShowArtworkToEdit: TvShow?

	// Error Handling - current # of error codes: 11
	private var _errorMessageLines: [String]?
	public var errorMessage: String? {
		guard let _errorMessageLines else { return nil }
		var message = ""
		for msg in _errorMessageLines {
			message = message + msg
			message = message + "\n"
		}

		return message
	}
	private(set) var errorTitle: String = ""

	public func showError(message: String, title: String, errorCode: Int) {
		errorTitle = message
		_errorMessageLines = [title, String(localized: "Error code: #\(errorCode)")]
	}

	public func appendErrorMessage(_ message: String, errorCode: Int) {
		if var _errorMessageLines {
			_errorMessageLines.append(message)
			_errorMessageLines.append(String(localized: "Error code: #\(errorCode)"))
			self._errorMessageLines = _errorMessageLines
		}
	}

	public func clearError() {
		_errorMessageLines = nil
		errorTitle = ""
	}
}

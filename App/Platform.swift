import SwiftUI
import UniformTypeIdentifiers
#if os(macOS)
import AppKit
#else
import UIKit
#endif

/// Small wrappers over the few AppKit/UIKit APIs the shared code needs.
enum Platform {
    static func copyToPasteboard(_ string: String) {
        #if os(macOS)
        NSPasteboard.general.clearContents()
        NSPasteboard.general.setString(string, forType: .string)
        #else
        UIPasteboard.general.string = string
        #endif
    }

    /// The OPML type declared in Info.plist (UTImportedTypeDeclarations). The system has no type for .opml files
    /// of its own, so without the declaration a downloaded .opml file is only data and cannot be selected.
    static let opmlType = UTType(importedAs: "org.opml.opml", conformingTo: .xml)
}

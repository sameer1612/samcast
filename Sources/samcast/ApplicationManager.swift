import AppKit

final class ApplicationManager {
  func activate(bundleId: String) {
    if let app = NSWorkspace.shared.runningApplications.first(
      where: { $0.bundleIdentifier == bundleId }
    ) {
      app.activate(
        options: [.activateAllWindows]
      )
      return
    }
    guard
      let appURL = NSWorkspace.shared.urlForApplication(
        withBundleIdentifier: bundleId
      )
    else {
      print("Application not found: \(bundleId)")
      return
    }
    NSWorkspace.shared.openApplication(
      at: appURL,
      configuration: NSWorkspace.OpenConfiguration()
    )
  }
}

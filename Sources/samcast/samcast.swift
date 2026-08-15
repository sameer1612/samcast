import AppKit
import Carbon

// MARK: - Configuration
struct Config: Codable {
    let shortcuts: [String: Shortcut]
}
struct Shortcut: Codable {
    let action: String
    let bundleId: String
}
func loadConfig() -> Config {
    let configURL = URL(fileURLWithPath: "config.json")
    do {
        let data = try Data(contentsOf: configURL)
        return try JSONDecoder().decode(Config.self, from: data)
    } catch {
        fatalError("Failed to load config.json: \(error)")
    }
}
// MARK: - Application
let config = loadConfig()
guard let githubShortcut = config.shortcuts["option+g"] else {
    fatalError("option+g is not configured")
}
let bundleID = githubShortcut.bundleId
func activateGitHubDesktop() {
    if let app = NSWorkspace.shared.runningApplications.first(
        where: { $0.bundleIdentifier == bundleID }
    ) {
        print("Activating \(bundleID)")
        app.activate(
            options: [.activateAllWindows]
        )
    } else {
        print("Launching \(bundleID)")
        if let appURL = NSWorkspace.shared.urlForApplication(
            withBundleIdentifier: bundleID
        ) {
            NSWorkspace.shared.openApplication(
                at: appURL,
                configuration: NSWorkspace.OpenConfiguration()
            )
        } else {
            print("Could not find application: \(bundleID)")
        }
    }
}
// MARK: - Hotkey
final class HotKeyManager {
    private var hotKeyRef: EventHotKeyRef?
    private var eventHandler: EventHandlerRef?
    func register() {
        let hotKeyID = EventHotKeyID(
            signature: OSType(0x5341_4D43),
            id: 1
        )
        let status = RegisterEventHotKey(
            UInt32(kVK_ANSI_G),
            UInt32(optionKey),
            hotKeyID,
            GetApplicationEventTarget(),
            0,
            &hotKeyRef
        )
        print("Hotkey registration status: \(status)")
        var eventType = EventTypeSpec(
            eventClass: OSType(kEventClassKeyboard),
            eventKind: UInt32(kEventHotKeyPressed)
        )
        let selfPointer = Unmanaged.passUnretained(self).toOpaque()
        InstallEventHandler(
            GetApplicationEventTarget(),
            { _, _, userData in
                guard let userData else {
                    return noErr
                }
                let manager = Unmanaged<HotKeyManager>
                    .fromOpaque(userData)
                    .takeUnretainedValue()
                manager.handleHotKey()
                return noErr
            },
            1,
            &eventType,
            selfPointer,
            &eventHandler
        )
    }
    private func handleHotKey() {
        activateGitHubDesktop()
    }
    deinit {
        if let hotKeyRef {
            UnregisterEventHotKey(hotKeyRef)
        }
        if let eventHandler {
            RemoveEventHandler(eventHandler)
        }
    }
}
// MARK: - Main
let hotKeyManager = HotKeyManager()
hotKeyManager.register()
print("samcast running — ⌥G → GitHub Desktop")
NSApplication.shared.run()

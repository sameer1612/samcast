import AppKit

let config = loadConfig()
let applicationManager = ApplicationManager()
let hotKeyManager = HotKeyManager(
  config: config,
  applicationManager: applicationManager,
)
hotKeyManager.register()
print("")
print("sam-launcher running")
print("Configured shortcuts: \(config.shortcuts.count)")
print("")
for shortcut in config.shortcuts.keys.sorted() {
  print("  \(shortcut) → \(config.shortcuts[shortcut]!.action)")
}
print("")
print("Waiting for shortcuts...")
NSApplication.shared.run()

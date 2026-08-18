import AppKit
@preconcurrency import Carbon

@MainActor
final class HotKeyManager {
  private let config: Config
  private let applicationManager: ApplicationManager
  private var hotKeyRefs: [EventHotKeyRef] = []
  private var eventHandler: EventHandlerRef?
  init(
    config: Config,
    applicationManager: ApplicationManager,
  ) {
    self.config = config
    self.applicationManager = applicationManager
  }
  func register() {
    installEventHandler()
    var id: UInt32 = 1
    for (shortcutString, shortcut) in config.shortcuts.sorted(
      by: { $0.key < $1.key }
    ) {
      let parsed = parseShortcut(shortcutString)
      let hotKeyID = EventHotKeyID(
        signature: OSType(0x5341_4D43),
        id: id
      )
      var hotKeyRef: EventHotKeyRef?
      let status = RegisterEventHotKey(
        parsed.keyCode,
        parsed.modifiers,
        hotKeyID,
        GetApplicationEventTarget(),
        0,
        &hotKeyRef
      )
      if status == noErr {
        if let hotKeyRef {
          hotKeyRefs.append(hotKeyRef)
        }
        print("Registered \(shortcutString) → \(shortcut.action)")
      } else {
        print(
          "Failed to register \(shortcutString): \(status)"
        )
      }
      id += 1
    }
  }
  private func installEventHandler() {
    var eventType = EventTypeSpec(
      eventClass: OSType(kEventClassKeyboard),
      eventKind: UInt32(kEventHotKeyPressed)
    )
    let selfPointer =
      Unmanaged
      .passUnretained(self)
      .toOpaque()
    let status = InstallEventHandler(
      GetApplicationEventTarget(),
      { _, event, userData in
        guard let event,
          let userData
        else {
          return noErr
        }
        var hotKeyID = EventHotKeyID()
        let result = GetEventParameter(
          event,
          EventParamName(kEventParamDirectObject),
          EventParamType(typeEventHotKeyID),
          nil,
          MemoryLayout<EventHotKeyID>.size,
          nil,
          &hotKeyID
        )
        guard result == noErr else {
          return result
        }
        let manager = Unmanaged<HotKeyManager>
          .fromOpaque(userData)
          .takeUnretainedValue()
        Task { @MainActor in
          manager.handle(hotKeyID.id)
        }
        return noErr
      },
      1,
      &eventType,
      selfPointer,
      &eventHandler
    )
    if status != noErr {
      print("Failed to install hotkey event handler: \(status)")
    }
  }
  private func handle(_ id: UInt32) {
    let shortcuts = config.shortcuts.sorted {
      $0.key < $1.key
    }
    let index = Int(id) - 1
    guard shortcuts.indices.contains(index) else {
      print("Unknown hotkey ID: \(id)")
      return
    }
    let shortcut = shortcuts[index].value
    switch shortcut.action {
    case "activate":
      guard let bundleId = shortcut.bundleId else {
        print("activate shortcut has no bundleId")
        return
      }
      applicationManager.activate(bundleId: bundleId)
    default:
      print("Unknown action: \(shortcut.action)")
    }
  }
  @MainActor
  deinit {
    for hotKeyRef in hotKeyRefs {
      UnregisterEventHotKey(hotKeyRef)
    }
    if let eventHandler {
      RemoveEventHandler(eventHandler)
    }
  }
}

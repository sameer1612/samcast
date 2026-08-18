import Carbon
import Foundation

struct Config: Codable {
  let shortcuts: [String: Shortcut]
}
struct Shortcut: Codable {
  let action: String
  let bundleId: String?
  let width: Double?
  let height: Double?
  let center: Bool?
}
struct ParsedShortcut {
  let keyCode: UInt32
  let modifiers: UInt32
}
func loadConfig() -> Config {
  let home = FileManager.default.homeDirectoryForCurrentUser
  let configURL = home.appendingPathComponent(".config")
    .appendingPathComponent("sam-launcher")
    .appendingPathComponent("config.json")
  do {
    let data = try Data(contentsOf: configURL)
    return try JSONDecoder().decode(Config.self, from: data)
  } catch {
    fatalError("Failed to load config.json: \(error)")
  }
}
func parseShortcut(_ value: String) -> ParsedShortcut {
  let parts =
    value
    .lowercased()
    .split(separator: "+")
    .map(String.init)
  guard let key = parts.last else {
    fatalError("Invalid shortcut: \(value)")
  }
  var modifiers: UInt32 = 0
  for modifier in parts.dropLast() {
    switch modifier {
    case "cmd", "command":
      modifiers |= UInt32(cmdKey)
    case "option", "alt":
      modifiers |= UInt32(optionKey)
    case "shift":
      modifiers |= UInt32(shiftKey)
    case "ctrl", "control":
      modifiers |= UInt32(controlKey)
    default:
      fatalError("Unknown modifier '\(modifier)' in shortcut '\(value)'")
    }
  }
  return ParsedShortcut(
    keyCode: keyCode(for: key),
    modifiers: modifiers
  )
}
private func keyCode(for key: String) -> UInt32 {
  switch key {
  // Letters
  case "a": return UInt32(kVK_ANSI_A)
  case "b": return UInt32(kVK_ANSI_B)
  case "c": return UInt32(kVK_ANSI_C)
  case "d": return UInt32(kVK_ANSI_D)
  case "e": return UInt32(kVK_ANSI_E)
  case "f": return UInt32(kVK_ANSI_F)
  case "g": return UInt32(kVK_ANSI_G)
  case "h": return UInt32(kVK_ANSI_H)
  case "i": return UInt32(kVK_ANSI_I)
  case "j": return UInt32(kVK_ANSI_J)
  case "k": return UInt32(kVK_ANSI_K)
  case "l": return UInt32(kVK_ANSI_L)
  case "m": return UInt32(kVK_ANSI_M)
  case "n": return UInt32(kVK_ANSI_N)
  case "o": return UInt32(kVK_ANSI_O)
  case "p": return UInt32(kVK_ANSI_P)
  case "q": return UInt32(kVK_ANSI_Q)
  case "r": return UInt32(kVK_ANSI_R)
  case "s": return UInt32(kVK_ANSI_S)
  case "t": return UInt32(kVK_ANSI_T)
  case "u": return UInt32(kVK_ANSI_U)
  case "v": return UInt32(kVK_ANSI_V)
  case "w": return UInt32(kVK_ANSI_W)
  case "x": return UInt32(kVK_ANSI_X)
  case "y": return UInt32(kVK_ANSI_Y)
  case "z": return UInt32(kVK_ANSI_Z)
  // Numbers
  case "0": return UInt32(kVK_ANSI_0)
  case "1": return UInt32(kVK_ANSI_1)
  case "2": return UInt32(kVK_ANSI_2)
  case "3": return UInt32(kVK_ANSI_3)
  case "4": return UInt32(kVK_ANSI_4)
  case "5": return UInt32(kVK_ANSI_5)
  case "6": return UInt32(kVK_ANSI_6)
  case "7": return UInt32(kVK_ANSI_7)
  case "8": return UInt32(kVK_ANSI_8)
  case "9": return UInt32(kVK_ANSI_9)
  // Navigation
  case "left": return UInt32(kVK_LeftArrow)
  case "right": return UInt32(kVK_RightArrow)
  case "up": return UInt32(kVK_UpArrow)
  case "down": return UInt32(kVK_DownArrow)
  // Common keys
  case "space":
    return UInt32(kVK_Space)
  case "return", "enter":
    return UInt32(kVK_Return)
  case "tab":
    return UInt32(kVK_Tab)
  case "esc", "escape":
    return UInt32(kVK_Escape)
  case "delete", "backspace":
    return UInt32(kVK_Delete)
  default:
    fatalError("Unsupported key '\(key)'")
  }
}

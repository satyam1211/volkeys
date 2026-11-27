import AppKit
import Carbon

func post(_ n: Int) {
  for down in [true, false] {
    let f = down ? 0xa00 : 0xb00
    let e = NSEvent.otherEvent(with: .systemDefined, location: .zero, modifierFlags: NSEvent.ModifierFlags(rawValue: UInt(f)), timestamp: 0, windowNumber: 0, context: nil, subtype: 8, data1: (n << 16) | f, data2: -1)
    e?.cgEvent?.post(tap: .cghidEventTap)
  }
}

let actions: [UInt32: Int] = [1: 0, 2: 1, 3: 7]   // up, down, mute
var timer: Timer?

var spec = [
  EventTypeSpec(eventClass: OSType(kEventClassKeyboard), eventKind: UInt32(kEventHotKeyPressed)),
  EventTypeSpec(eventClass: OSType(kEventClassKeyboard), eventKind: UInt32(kEventHotKeyReleased))
]
InstallEventHandler(GetApplicationEventTarget(), { _, ev, _ in
  var hk = EventHotKeyID()
  GetEventParameter(ev, EventParamName(kEventParamDirectObject), EventParamType(typeEventHotKeyID), nil, MemoryLayout<EventHotKeyID>.size, nil, &hk)
  timer?.invalidate(); timer = nil
  if GetEventKind(ev) == UInt32(kEventHotKeyPressed), let n = actions[hk.id] {
    post(n)
    if n != 7 {
      let t = Timer(fire: Date().addingTimeInterval(0.4), interval: 0.08, repeats: true) { _ in post(n) }
      RunLoop.main.add(t, forMode: .common)
      timer = t
    }
  }
  return noErr
}, 2, &spec, nil, nil)

let mods = UInt32(controlKey | optionKey | cmdKey)
let keys: [(UInt32, UInt32)] = [(1, 30), (2, 33), (3, 46)]   // ]  [  M
for (id, code) in keys {
  var ref: EventHotKeyRef?
  RegisterEventHotKey(code, mods, EventHotKeyID(signature: 0x766F6C6B, id: id), GetApplicationEventTarget(), 0, &ref)
}

NSApplication.shared.setActivationPolicy(.prohibited)
NSApplication.shared.run()

// Listens for Option+Shift+E and runs toggle.sh. Uses a registered hotkey, so it
// can't see any other key and needs no Accessibility or Input Monitoring access.
import AppKit
import Carbon.HIToolbox

let script = CommandLine.arguments.dropFirst().first ?? NSHomeDirectory() + "/mac-rice/toggle/toggle.sh"
var running: Process?

func toggle() {
    if running?.isRunning == true { return }  // ignore presses while switching
    let p = Process()
    p.executableURL = URL(fileURLWithPath: "/bin/bash")
    p.arguments = [script]
    do { try p.run(); running = p } catch { NSLog("toggle failed: \(error)") }
}

var spec = EventTypeSpec(eventClass: OSType(kEventClassKeyboard), eventKind: UInt32(kEventHotKeyPressed))
InstallEventHandler(GetApplicationEventTarget(), { _, _, _ in toggle(); return noErr }, 1, &spec, nil, nil)

var ref: EventHotKeyRef?
let status = RegisterEventHotKey(UInt32(kVK_ANSI_E), UInt32(optionKey | shiftKey),
                                 EventHotKeyID(signature: 0x4D524943, id: 1), GetApplicationEventTarget(), 0, &ref)
print("hotkey registered: \(status == noErr) (\(status))")
fflush(stdout)
if status != noErr { exit(1) }

let app = NSApplication.shared
app.setActivationPolicy(.prohibited)
app.run()

// Reverses scrolling (both directions) for wheel mice only. Trackpads (and Magic Mouse) send
// "continuous" scroll events, which pass through untouched. Sees scroll events only.
import AppKit

func flip(_ e: CGEvent) {
    guard e.getIntegerValueField(.scrollWheelEventIsContinuous) == 0 else { return }
    let axes: [(CGEventField, CGEventField, CGEventField)] = [
        (.scrollWheelEventDeltaAxis1, .scrollWheelEventPointDeltaAxis1, .scrollWheelEventFixedPtDeltaAxis1),  // up/down
        (.scrollWheelEventDeltaAxis2, .scrollWheelEventPointDeltaAxis2, .scrollWheelEventFixedPtDeltaAxis2),  // left/right
    ]
    for (line, point, fixed) in axes {
        let l = e.getIntegerValueField(line), p = e.getIntegerValueField(point), f = e.getDoubleValueField(fixed)
        // Setting the line delta recalculates the other two, so it goes first.
        e.setIntegerValueField(line, value: -l)
        e.setIntegerValueField(point, value: -p)
        e.setDoubleValueField(fixed, value: -f)
    }
}

if CommandLine.arguments.contains("--test") {
    func values(_ e: CGEvent) -> [Double] {
        [e.getDoubleValueField(.scrollWheelEventDeltaAxis1), e.getDoubleValueField(.scrollWheelEventPointDeltaAxis1),
         e.getDoubleValueField(.scrollWheelEventFixedPtDeltaAxis1), e.getDoubleValueField(.scrollWheelEventDeltaAxis2),
         e.getDoubleValueField(.scrollWheelEventPointDeltaAxis2), e.getDoubleValueField(.scrollWheelEventFixedPtDeltaAxis2)]
    }
    var ok = true
    for (name, continuous, sign) in [("wheel", Int64(0), -1.0), ("trackpad", Int64(1), 1.0)] {
        let e = CGEvent(scrollWheelEvent2Source: nil, units: .line, wheelCount: 2, wheel1: 3, wheel2: 2, wheel3: 0)!
        e.setIntegerValueField(.scrollWheelEventIsContinuous, value: continuous)
        let before = values(e); flip(e); let after = values(e)
        let good = before[0] != 0 && before[3] != 0 && (0..<6).allSatisfy { after[$0] == sign * before[$0] }
        print(name, before, "->", after, good ? "ok" : "WRONG"); ok = ok && good
    }
    exit(ok ? 0 : 1)
}

// Ask for Accessibility once, ever. After that, wait quietly until it is granted.
let asked = NSHomeDirectory() + "/mac-rice/scroll/.asked"
if !AXIsProcessTrusted() {
    if !FileManager.default.fileExists(atPath: asked) {
        FileManager.default.createFile(atPath: asked, contents: nil)
        _ = AXIsProcessTrustedWithOptions([kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: true] as CFDictionary)
    }
    // A running process can keep seeing the old answer, so start over (same process) to re-check.
    sleep(5)
    var args = CommandLine.arguments.map { strdup($0) } + [nil]
    execv(Bundle.main.executablePath!, &args)
    exit(1)
}

var tap: CFMachPort?
tap = CGEvent.tapCreate(tap: .cgSessionEventTap, place: .headInsertEventTap, options: .defaultTap,
                        eventsOfInterest: CGEventMask(1 << CGEventType.scrollWheel.rawValue),
                        callback: { _, type, event, _ in
    if type == .scrollWheel {
        flip(event)
    } else if type == .tapDisabledByTimeout || type == .tapDisabledByUserInput {
        if !AXIsProcessTrusted() { exit(1) }  // permission removed: restart and wait
        if let t = tap { CGEvent.tapEnable(tap: t, enable: true) }
    }
    return Unmanaged.passUnretained(event)
}, userInfo: nil)
guard let tap else { print("could not listen for scrolling"); exit(1) }
CFRunLoopAddSource(CFRunLoopGetMain(), CFMachPortCreateRunLoopSource(nil, tap, 0), .commonModes)
print("reversing mouse wheel"); fflush(stdout)
CFRunLoopRun()

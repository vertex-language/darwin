// Apple's AppKit framework (`darwin/appkit`): the application, windows,
// views, events, screens, the cursor, the pasteboard, panels, alerts and
// menus. One file per class; each keeps its constants and cached selectors.

package appkit

import { nullMut } from "ptr"
import { OnceLock } from "sync"
import { Retained, Sel, send0, sendBoolPtr2, sendVoidPtrPtrBoolPtr } from "darwin/objc"
import { NSString, NSArray } from "darwin/foundation"

@cfg(target_os = "macos")
static SEL_ALLOC: OnceLock<Sel> = OnceLock.new()

@cfg(target_os = "macos")
static SEL_FRAME: OnceLock<Sel> = OnceLock.new()

@cfg(target_os = "macos")
static SEL_SCALE: OnceLock<Sel> = OnceLock.new()

@cfg(target_os = "macos")
func appearanceIsDark(appearance: *mut c_void) -> bool {
    if appearance.isNull() {
        return false
    }
    let nameObj = unsafe { send0(appearance, Sel.register("name")) }
    let name = unsafe { NSString.rawToString(nameObj) }
    name.asStr().contains("Dark")
}

/// Runs `sel` on `target` on the main thread from any thread, in the run
/// loop's common modes (`performSelectorOnMainThread:withObject:waitUntilDone:modes:`).
@cfg(target_os = "macos")
public unsafe func performOnMainThread(target: *mut c_void, sel: Sel, arg: *mut c_void, modes: &Retained<NSArray>) {
    unsafe {
        sendVoidPtrPtrBoolPtr(
            target,
            Sel.register("performSelectorOnMainThread:withObject:waitUntilDone:modes:"),
            sel.asRaw(),
            arg,
            false,
            modes.asRaw(),
        )
    }
}

@cfg(target_os = "macos")
unsafe func objcRespondsTo(obj: *mut c_void, sel: Sel) -> bool {
    unsafe { sendBoolPtr2(obj, Sel.register("respondsToSelector:"), sel.asRaw(), nullMut<c_void>()) }
}

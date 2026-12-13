// `CADisplayLink`: a callback at each display refresh.

package quartzcore

import {
    ObjcClass, Retained, Sel, sendVoid0, sendF64Ret, sendVoidBool, sendBoolRet, sendVoidPtr2,
} from "darwin/objc"
import { NSRunLoop } from "darwin/foundation"

/// `CADisplayLink`: a callback once per display refresh. On macOS 14+ it
/// comes from `NSView.displayLink`, which follows the view's screen.
public struct CADisplayLink

implement ObjcClass for CADisplayLink {
    func className() -> &static string { "CADisplayLink" }
}

implement CADisplayLink {
    /// Schedules the link on the main run loop in the common modes, so it
    /// keeps firing during live resize and modal panels.
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func addToMainRunLoop(link: &Retained<CADisplayLink>) {
        let modes = NSRunLoop.commonModes()
        unsafe { sendVoidPtr2(link.asRaw(), Sel.register("addToRunLoop:forMode:"), NSRunLoop.mainRaw(), modes.asRaw()) }
    }

    @cfg(any(target_os = "macos", target_os = "ios"))
    public func setPaused(link: &Retained<CADisplayLink>, paused: bool) {
        unsafe { sendVoidBool(link.asRaw(), Sel.register("setPaused:"), paused) }
    }

    @cfg(any(target_os = "macos", target_os = "ios"))
    public func isPaused(link: &Retained<CADisplayLink>) -> bool {
        unsafe { sendBoolRet(link.asRaw(), Sel.register("isPaused")) }
    }

    /// When the last frame was shown, in `CACurrentMediaTime` seconds.
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func timestamp(link: &Retained<CADisplayLink>) -> float64 {
        unsafe { sendF64Ret(link.asRaw(), Sel.register("timestamp")) }
    }

    /// When the next frame will be shown, in `CACurrentMediaTime` seconds.
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func targetTimestamp(link: &Retained<CADisplayLink>) -> float64 {
        unsafe { sendF64Ret(link.asRaw(), Sel.register("targetTimestamp")) }
    }

    /// Removes the link from every run loop and releases its target.
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func invalidate(link: &Retained<CADisplayLink>) {
        unsafe { sendVoid0(link.asRaw(), Sel.register("invalidate")) }
    }
}

// `NSCursor`: system cursors, hiding, warping and locking.

package appkit

import { OnceLock } from "sync"
import { Class, Sel, send0, sendVoid0 } from "darwin/objc"
import {
    CGPoint, warpMouseCursorPosition, associateMouseAndMouseCursorPosition,
} from "darwin/coregraphics"

@cfg(target_os = "macos")
static CLS_NSCURSOR: OnceLock<Class> = OnceLock.new()

public struct NSCursor

implement NSCursor {
    @cfg(target_os = "macos")
    public func setNamed(selectorName: &string) {
        let cls = CLS_NSCURSOR.getOrInit(func() -> Class { Class.getOrPanic("NSCursor") })
        let cur = unsafe { send0(cls.asRaw(), Sel.register(selectorName)) }
        if !cur.isNull() {
            unsafe { sendVoid0(cur, Sel.register("set")) }
        }
    }

    @cfg(target_os = "macos")
    public func hide() {
        let cls = CLS_NSCURSOR.getOrInit(func() -> Class { Class.getOrPanic("NSCursor") })
        unsafe { sendVoid0(cls.asRaw(), Sel.register("hide")) }
    }

    @cfg(target_os = "macos")
    public func unhide() {
        let cls = CLS_NSCURSOR.getOrInit(func() -> Class { Class.getOrPanic("NSCursor") })
        unsafe { sendVoid0(cls.asRaw(), Sel.register("unhide")) }
    }

    /// Moves the pointer to `point` in global display coordinates (origin at
    /// the top-left of the primary display).
    @cfg(target_os = "macos")
    public func warp(point: CGPoint) -> bool {
        warpMouseCursorPosition(point)
    }

    /// Detaches (`false`) or reattaches (`true`) the pointer from mouse
    /// movement. While detached, the pointer stays put and only deltas arrive.
    @cfg(target_os = "macos")
    public func setAssociatedWithMouse(connected: bool) -> bool {
        associateMouseAndMouseCursorPosition(connected)
    }
}

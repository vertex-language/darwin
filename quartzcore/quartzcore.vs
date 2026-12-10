// Typed bindings for Apple's QuartzCore framework (`objc/quartzcore`).

package quartzcore

import { OnceLock } from "sync"
import {
    ObjcClass, Retained, Class, Sel,
    send0, sendVoid0, sendVoidF64, sendF64Ret, sendVoidBool, sendBoolRet, sendVoidPtr2,
} from "objc"
import { NSRunLoop } from "objc/foundation"

@cfg(any(target_os = "macos", target_os = "ios"))
@link(name = "QuartzCore", kind = "framework")
unsafe extern "C" {}

/// `CAMetalLayer` — CoreAnimation layer backed by Metal drawables for `gpu`.
public struct CAMetalLayer

implement ObjcClass for CAMetalLayer {
    func className() -> &static string { "CAMetalLayer" }
}

@cfg(any(target_os = "macos", target_os = "ios"))
static CLS_CAMETALLAYER: OnceLock<Class> = OnceLock.new()
@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_LAYER: OnceLock<Sel> = OnceLock.new()
@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_SET_CONTENTS_SCALE: OnceLock<Sel> = OnceLock.new()
@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_CONTENTS_SCALE: OnceLock<Sel> = OnceLock.new()
@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_SET_OPAQUE: OnceLock<Sel> = OnceLock.new()
@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_IS_OPAQUE: OnceLock<Sel> = OnceLock.new()

implement CAMetalLayer {
    /// Allocates and returns a new `CAMetalLayer`.
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func new() -> Option<Retained<CAMetalLayer>> {
        let cls = CLS_CAMETALLAYER.getOrInit(func() -> Class { Class.getOrPanic("CAMetalLayer") })
        let sel = SEL_LAYER.getOrInit(func() -> Sel { Sel.register("layer") })
        let raw = unsafe { send0(cls.asRaw(), *sel) }
        unsafe { Retained<CAMetalLayer>.retain(raw) }
    }

    @cfg(any(target_os = "macos", target_os = "ios"))
    public func setContentsScale(layer: &Retained<CAMetalLayer>, scale: float64) {
        let sel = SEL_SET_CONTENTS_SCALE.getOrInit(func() -> Sel { Sel.register("setContentsScale:") })
        unsafe { sendVoidF64(layer.asRaw(), *sel, scale) }
    }

    @cfg(any(target_os = "macos", target_os = "ios"))
    public func contentsScale(layer: &Retained<CAMetalLayer>) -> float64 {
        let sel = SEL_CONTENTS_SCALE.getOrInit(func() -> Sel { Sel.register("contentsScale") })
        unsafe { sendF64Ret(layer.asRaw(), *sel) }
    }

    @cfg(any(target_os = "macos", target_os = "ios"))
    public func setOpaque(layer: &Retained<CAMetalLayer>, opaque: bool) {
        let sel = SEL_SET_OPAQUE.getOrInit(func() -> Sel { Sel.register("setOpaque:") })
        unsafe { sendVoidBool(layer.asRaw(), *sel, opaque) }
    }

    @cfg(any(target_os = "macos", target_os = "ios"))
    public func isOpaque(layer: &Retained<CAMetalLayer>) -> bool {
        let sel = SEL_IS_OPAQUE.getOrInit(func() -> Sel { Sel.register("isOpaque") })
        unsafe { sendBoolRet(layer.asRaw(), *sel) }
    }
}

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

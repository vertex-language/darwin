// Typed bindings for Apple's AppKit framework (`objc/appkit`).

package appkit

import { nullMut } from "ptr"
import { OnceLock } from "sync"
import {
    ObjcClass, Retained, MainThread, Class, Sel, Block, CGPoint, CGSize, CGRect,
    send0, sendVoid0, sendPtr1, sendVoidPtr1, sendBoolPtr2,
    sendBoolRet, sendVoidBool, sendIntRet, sendVoidInt, sendUintRet,
    sendUint16Ret, sendVoidUint, sendF64Ret, sendSize, sendPointRet, sendRectRet,
    sendVoidPtr2, sendPtr2, sendPtr3, sendF32Ret, sendVoidPoint, sendPtrRect,
    sendRectRect, sendPointPointPtr, sendVoidPtrPtrBoolPtr, sendPtrRectUintPtrPtr,
    allocInit, sendVoidPtrInt,
} from "objc"
import { NSString, NSDate, NSURL, NSArray } from "objc/foundation"
import { CAMetalLayer, CADisplayLink } from "objc/quartzcore"

@cfg(target_os = "macos")
@link(name = "CoreGraphics", kind = "framework")
unsafe extern "C" {
    func CGWarpMouseCursorPosition(point: CGPoint) -> int32
    func CGAssociateMouseAndMouseCursorPosition(connected: uint8) -> int32
}

@cfg(target_os = "macos")
@link(name = "AppKit", kind = "framework")
unsafe extern "C" {
    @linkName("objc_msgSend")
    func cMsgInitWindow(obj: *mut c_void, sel: *mut c_void, rect: CGRect, style: uint64, backing: uint64, deferFlag: uint8) -> *mut c_void
    @linkName("objc_msgSend")
    func cMsgNextEvent(app: *mut c_void, sel: *mut c_void, mask: uint64, until: *mut c_void, mode: *mut c_void, dq: uint8) -> *mut c_void
    @linkName("objc_msgSend")
    func cMsgOtherEvent(
        cls: *mut c_void, sel: *mut c_void, evType: uint64, loc: CGPoint, mods: uint64,
        ts: float64, winNum: int64, ctx: *mut c_void, sub: int16, d1: int64, d2: int64
    ) -> *mut c_void
    @linkName("objc_msgSend")
    func cMsgPostEvent(app: *mut c_void, sel: *mut c_void, ev: *mut c_void, atStart: uint8)
}

// ---------------------------------------------------------------------------
// AppKit constants
// ---------------------------------------------------------------------------

public const NS_WINDOW_STYLE_BORDERLESS: uint64 = 0
public const NS_WINDOW_STYLE_TITLED: uint64 = 1
public const NS_WINDOW_STYLE_CLOSABLE: uint64 = 2
public const NS_WINDOW_STYLE_MINIATURIZABLE: uint64 = 4
public const NS_WINDOW_STYLE_RESIZABLE: uint64 = 8
public const NS_WINDOW_STYLE_FULLSCREEN: uint64 = 16384

public const NS_BACKING_STORE_BUFFERED: uint64 = 2

public const NS_EVENT_LEFT_MOUSE_DOWN: uint64 = 1
public const NS_EVENT_LEFT_MOUSE_UP: uint64 = 2
public const NS_EVENT_RIGHT_MOUSE_DOWN: uint64 = 3
public const NS_EVENT_RIGHT_MOUSE_UP: uint64 = 4
public const NS_EVENT_MOUSE_MOVED: uint64 = 5
public const NS_EVENT_LEFT_MOUSE_DRAGGED: uint64 = 6
public const NS_EVENT_RIGHT_MOUSE_DRAGGED: uint64 = 7
public const NS_EVENT_KEY_DOWN: uint64 = 10
public const NS_EVENT_KEY_UP: uint64 = 11
public const NS_EVENT_FLAGS_CHANGED: uint64 = 12
public const NS_EVENT_APPLICATION_DEFINED: uint64 = 15
public const NS_EVENT_SCROLL_WHEEL: uint64 = 22
public const NS_EVENT_OTHER_MOUSE_DOWN: uint64 = 25
public const NS_EVENT_OTHER_MOUSE_UP: uint64 = 26
public const NS_EVENT_OTHER_MOUSE_DRAGGED: uint64 = 27

public const NS_EVENT_MOD_SHIFT: uint64 = 1 << 17
public const NS_EVENT_MOD_CONTROL: uint64 = 1 << 18
public const NS_EVENT_MOD_OPTION: uint64 = 1 << 19
public const NS_EVENT_MOD_COMMAND: uint64 = 1 << 20

public const NS_ALERT_STYLE_WARNING: uint64 = 0
public const NS_ALERT_STYLE_INFORMATIONAL: uint64 = 1
public const NS_ALERT_STYLE_CRITICAL: uint64 = 2

// ---------------------------------------------------------------------------
// Cached selectors & classes (0 allocs on hot paths)
// ---------------------------------------------------------------------------

@cfg(target_os = "macos")
static CLS_NSAPP: OnceLock<Class> = OnceLock.new()
@cfg(target_os = "macos")
static CLS_NSWINDOW: OnceLock<Class> = OnceLock.new()
@cfg(target_os = "macos")
static CLS_NSEVENT: OnceLock<Class> = OnceLock.new()
@cfg(target_os = "macos")
static CLS_NSCOLOR: OnceLock<Class> = OnceLock.new()
@cfg(target_os = "macos")
static CLS_NSCURSOR: OnceLock<Class> = OnceLock.new()
@cfg(target_os = "macos")
static CLS_NSSCREEN: OnceLock<Class> = OnceLock.new()
@cfg(target_os = "macos")
static CLS_NSPASTEBOARD: OnceLock<Class> = OnceLock.new()
@cfg(target_os = "macos")
static CLS_NSOPENPANEL: OnceLock<Class> = OnceLock.new()
@cfg(target_os = "macos")
static CLS_NSSAVEPANEL: OnceLock<Class> = OnceLock.new()
@cfg(target_os = "macos")
static CLS_NSALERT: OnceLock<Class> = OnceLock.new()

@cfg(target_os = "macos")
static SEL_ALLOC: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_INIT: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_SHARED_APP: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_SET_ACTIVATION_POLICY: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_FINISH_LAUNCHING: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_ACTIVATE_IGNORING: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_NEXT_EVENT: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_SEND_EVENT: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_UPDATE_WINDOWS: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_POST_EVENT: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_OTHER_EVENT: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_FRAME: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_SCALE: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_TITLE: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_SET_TITLE: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_IS_VISIBLE: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_IS_KEY_WINDOW: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_EFFECTIVE_APPEARANCE: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_NAME: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_EVENT_TYPE: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_EVENT_WINDOW: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_KEY_CODE: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_MOD_FLAGS: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_IS_REPEAT: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_CHARACTERS: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_LOCATION_IN_WIN: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_BUTTON_NUMBER: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_PRECISE_SCROLL: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_SCROLL_DX: OnceLock<Sel> = OnceLock.new()
@cfg(target_os = "macos")
static SEL_SCROLL_DY: OnceLock<Sel> = OnceLock.new()

// ---------------------------------------------------------------------------
// NSApplication
// ---------------------------------------------------------------------------

public struct NSApplication

implement ObjcClass for NSApplication {
    func className() -> &static string { "NSApplication" }
}

implement NSApplication {
    /// Returns the shared `NSApplication` instance (requires `MainThread`).
    @cfg(target_os = "macos")
    public func shared(_mtm: MainThread) -> Option<Retained<NSApplication>> {
        let cls = CLS_NSAPP.getOrInit(func() -> Class { Class.getOrPanic("NSApplication") })
        let sel = SEL_SHARED_APP.getOrInit(func() -> Sel { Sel.register("sharedApplication") })
        let raw = unsafe { send0(cls.asRaw(), *sel) }
        unsafe { Retained<NSApplication>.retain(raw) }
    }

    @cfg(target_os = "macos")
    public func setActivationPolicy(app: &Retained<NSApplication>, policy: int64) {
        let sel = SEL_SET_ACTIVATION_POLICY.getOrInit(func() -> Sel { Sel.register("setActivationPolicy:") })
        unsafe { sendVoidInt(app.asRaw(), *sel, policy) }
    }

    @cfg(target_os = "macos")
    public func finishLaunching(app: &Retained<NSApplication>) {
        let sel = SEL_FINISH_LAUNCHING.getOrInit(func() -> Sel { Sel.register("finishLaunching") })
        unsafe { sendVoid0(app.asRaw(), *sel) }
    }

    @cfg(target_os = "macos")
    public func activateIgnoringOtherApps(app: &Retained<NSApplication>, flag: bool) {
        let sel = SEL_ACTIVATE_IGNORING.getOrInit(func() -> Sel { Sel.register("activateIgnoringOtherApps:") })
        unsafe { sendVoidBool(app.asRaw(), *sel, flag) }
    }

    @cfg(target_os = "macos")
    public func nextEvent(
        app: &Retained<NSApplication>,
        mask: uint64,
        untilDate: &Retained<NSDate>,
        mode: &Retained<NSString>,
        dequeue: bool,
    ) -> Option<Retained<NSEvent>> {
        let sel = SEL_NEXT_EVENT.getOrInit(func() -> Sel { Sel.register("nextEventMatchingMask:untilDate:inMode:dequeue:") })
        let dq: uint8 = if dequeue { 1 } else { 0 }
        let raw = unsafe { cMsgNextEvent(app.asRaw(), sel.asRaw(), mask, untilDate.asRaw(), mode.asRaw(), dq) }
        unsafe { Retained<NSEvent>.retain(raw) }
    }

    @cfg(target_os = "macos")
    public func sendEvent(app: &Retained<NSApplication>, event: &Retained<NSEvent>) {
        let sel = SEL_SEND_EVENT.getOrInit(func() -> Sel { Sel.register("sendEvent:") })
        unsafe { sendVoidPtr1(app.asRaw(), *sel, event.asRaw()) }
    }

    @cfg(target_os = "macos")
    public func updateWindows(app: &Retained<NSApplication>) {
        let sel = SEL_UPDATE_WINDOWS.getOrInit(func() -> Sel { Sel.register("updateWindows") })
        unsafe { sendVoid0(app.asRaw(), *sel) }
    }

    /// Thread-safe wakeup: posts an `ApplicationDefined` event to wake `nextEvent`.
    @cfg(target_os = "macos")
    public func postWakeup() {
        let cls = CLS_NSAPP.getOrInit(func() -> Class { Class.getOrPanic("NSApplication") })
        let sharedSel = SEL_SHARED_APP.getOrInit(func() -> Sel { Sel.register("sharedApplication") })
        let appRaw = unsafe { send0(cls.asRaw(), *sharedSel) }
        if appRaw.isNull() {
            return
        }
        let evCls = CLS_NSEVENT.getOrInit(func() -> Class { Class.getOrPanic("NSEvent") })
        let otherSel = SEL_OTHER_EVENT.getOrInit(func() -> Sel {
            Sel.register("otherEventWithType:location:modifierFlags:timestamp:windowNumber:context:subtype:data1:data2:")
        })
        let evRaw = unsafe {
            cMsgOtherEvent(evCls.asRaw(), otherSel.asRaw(), NS_EVENT_APPLICATION_DEFINED, CGPoint.zero(), 0, 0.0, 0, nullMut<c_void>(), 0, 0, 0)
        }
        if !evRaw.isNull() {
            let postSel = SEL_POST_EVENT.getOrInit(func() -> Sel { Sel.register("postEvent:atStart:") })
            unsafe { cMsgPostEvent(appRaw, postSel.asRaw(), evRaw, 0) }
        }
    }
}

// ---------------------------------------------------------------------------
// NSView
// ---------------------------------------------------------------------------

public struct NSView

implement ObjcClass for NSView {
    func className() -> &static string { "NSView" }
}

implement NSView {
    /// Returns the view's frame `CGRect` via native ARM64 HFA4 return.
    @cfg(target_os = "macos")
    public func frame(view: &Retained<NSView>) -> CGRect {
        let sel = SEL_FRAME.getOrInit(func() -> Sel { Sel.register("frame") })
        unsafe { sendRectRet(view.asRaw(), *sel) }
    }

    @cfg(target_os = "macos")
    public func setWantsLayer(view: &Retained<NSView>, wants: bool) {
        unsafe { sendVoidBool(view.asRaw(), Sel.register("setWantsLayer:"), wants) }
    }

    @cfg(target_os = "macos")
    public func setMetalLayer(view: &Retained<NSView>, layer: &Retained<CAMetalLayer>) {
        unsafe { sendVoidPtr1(view.asRaw(), Sel.register("setLayer:"), layer.asRaw()) }
    }
}

// ---------------------------------------------------------------------------
// NSWindow
// ---------------------------------------------------------------------------

public struct NSWindow

implement ObjcClass for NSWindow {
    func className() -> &static string { "NSWindow" }
}

implement NSWindow {
    /// Allocates and initializes a new `NSWindow` with native `CGRect` HFA4 passing.
    @cfg(target_os = "macos")
    public func new(_mtm: MainThread, contentRect: CGRect, styleMask: uint64) -> Option<Retained<NSWindow>> {
        let cls = CLS_NSWINDOW.getOrInit(func() -> Class { Class.getOrPanic("NSWindow") })
        let allocSel = SEL_ALLOC.getOrInit(func() -> Sel { Sel.register("alloc") })
        let allocated = unsafe { send0(cls.asRaw(), *allocSel) }
        if allocated.isNull() {
            return None
        }
        let initSel = Sel.register("initWithContentRect:styleMask:backing:defer:")
        let raw = unsafe { cMsgInitWindow(allocated, initSel.asRaw(), contentRect, styleMask, NS_BACKING_STORE_BUFFERED, 0) }
        if raw.isNull() {
            return None
        }
        unsafe { sendVoidBool(raw, Sel.register("setReleasedWhenClosed:"), false) }
        unsafe { Retained<NSWindow>.fromRaw(raw) }
    }

    @cfg(target_os = "macos")
    public func contentView(win: &Retained<NSWindow>) -> Option<Retained<NSView>> {
        let raw = unsafe { send0(win.asRaw(), Sel.register("contentView")) }
        unsafe { Retained<NSView>.retain(raw) }
    }

    @cfg(target_os = "macos")
    public func frame(win: &Retained<NSWindow>) -> CGRect {
        let sel = SEL_FRAME.getOrInit(func() -> Sel { Sel.register("frame") })
        unsafe { sendRectRet(win.asRaw(), *sel) }
    }

    @cfg(target_os = "macos")
    public func backingScaleFactor(win: &Retained<NSWindow>) -> float64 {
        let sel = SEL_SCALE.getOrInit(func() -> Sel { Sel.register("backingScaleFactor") })
        let s = unsafe { sendF64Ret(win.asRaw(), *sel) }
        if s <= 0.0 { 1.0 } else { s }
    }

    @cfg(target_os = "macos")
    public func title(win: &Retained<NSWindow>) -> string {
        let sel = SEL_TITLE.getOrInit(func() -> Sel { Sel.register("title") })
        let raw = unsafe { send0(win.asRaw(), *sel) }
        unsafe { NSString.rawToString(raw) }
    }

    @cfg(target_os = "macos")
    public func setTitle(win: &Retained<NSWindow>, title: &string) {
        let sel = SEL_SET_TITLE.getOrInit(func() -> Sel { Sel.register("setTitle:") })
        let ns = NSString.fromStr(title)
        unsafe { sendVoidPtr1(win.asRaw(), *sel, ns.asRaw()) }
    }

    @cfg(target_os = "macos")
    public func setAcceptsMouseMovedEvents(win: &Retained<NSWindow>, accepts: bool) {
        unsafe { sendVoidBool(win.asRaw(), Sel.register("setAcceptsMouseMovedEvents:"), accepts) }
    }

    @cfg(target_os = "macos")
    public func setOpaque(win: &Retained<NSWindow>, opaque: bool) {
        unsafe { sendVoidBool(win.asRaw(), Sel.register("setOpaque:"), opaque) }
    }

    @cfg(target_os = "macos")
    public func setClearBackground(win: &Retained<NSWindow>) {
        let cls = CLS_NSCOLOR.getOrInit(func() -> Class { Class.getOrPanic("NSColor") })
        let clear = unsafe { send0(cls.asRaw(), Sel.register("clearColor")) }
        unsafe { sendVoidPtr1(win.asRaw(), Sel.register("setBackgroundColor:"), clear) }
    }

    @cfg(target_os = "macos")
    public func setContentSize(win: &Retained<NSWindow>, size: CGSize) {
        unsafe { sendSize(win.asRaw(), Sel.register("setContentSize:"), size) }
    }

    @cfg(target_os = "macos")
    public func setContentMinSize(win: &Retained<NSWindow>, size: CGSize) {
        unsafe { sendSize(win.asRaw(), Sel.register("setContentMinSize:"), size) }
    }

    @cfg(target_os = "macos")
    public func setContentMaxSize(win: &Retained<NSWindow>, size: CGSize) {
        unsafe { sendSize(win.asRaw(), Sel.register("setContentMaxSize:"), size) }
    }

    @cfg(target_os = "macos")
    public func center(win: &Retained<NSWindow>) {
        unsafe { sendVoid0(win.asRaw(), Sel.register("center")) }
    }

    @cfg(target_os = "macos")
    public func makeKeyAndOrderFront(win: &Retained<NSWindow>) {
        unsafe { sendVoidPtr1(win.asRaw(), Sel.register("makeKeyAndOrderFront:"), nullMut<c_void>()) }
    }

    @cfg(target_os = "macos")
    public func orderOut(win: &Retained<NSWindow>) {
        unsafe { sendVoidPtr1(win.asRaw(), Sel.register("orderOut:"), nullMut<c_void>()) }
    }

    @cfg(target_os = "macos")
    public func isVisible(win: &Retained<NSWindow>) -> bool {
        let sel = SEL_IS_VISIBLE.getOrInit(func() -> Sel { Sel.register("isVisible") })
        unsafe { sendBoolRet(win.asRaw(), *sel) }
    }

    @cfg(target_os = "macos")
    public func isKeyWindow(win: &Retained<NSWindow>) -> bool {
        let sel = SEL_IS_KEY_WINDOW.getOrInit(func() -> Sel { Sel.register("isKeyWindow") })
        unsafe { sendBoolRet(win.asRaw(), *sel) }
    }

    @cfg(target_os = "macos")
    public func styleMask(win: &Retained<NSWindow>) -> uint64 {
        unsafe { sendUintRet(win.asRaw(), Sel.register("styleMask")) }
    }

    @cfg(target_os = "macos")
    public func setStyleMask(win: &Retained<NSWindow>, mask: uint64) {
        unsafe { sendVoidUint(win.asRaw(), Sel.register("setStyleMask:"), mask) }
    }

    @cfg(target_os = "macos")
    public func isZoomed(win: &Retained<NSWindow>) -> bool {
        unsafe { sendBoolRet(win.asRaw(), Sel.register("isZoomed")) }
    }

    @cfg(target_os = "macos")
    public func zoom(win: &Retained<NSWindow>) {
        unsafe { sendVoidPtr1(win.asRaw(), Sel.register("zoom:"), nullMut<c_void>()) }
    }

    @cfg(target_os = "macos")
    public func miniaturize(win: &Retained<NSWindow>) {
        unsafe { sendVoidPtr1(win.asRaw(), Sel.register("miniaturize:"), nullMut<c_void>()) }
    }

    @cfg(target_os = "macos")
    public func deminiaturize(win: &Retained<NSWindow>) {
        unsafe { sendVoidPtr1(win.asRaw(), Sel.register("deminiaturize:"), nullMut<c_void>()) }
    }

    @cfg(target_os = "macos")
    public func toggleFullScreen(win: &Retained<NSWindow>) {
        unsafe { sendVoidPtr1(win.asRaw(), Sel.register("toggleFullScreen:"), nullMut<c_void>()) }
    }

    @cfg(target_os = "macos")
    public func isDarkAppearance(win: &Retained<NSWindow>) -> bool {
        let appSel = SEL_EFFECTIVE_APPEARANCE.getOrInit(func() -> Sel { Sel.register("effectiveAppearance") })
        let nameSel = SEL_NAME.getOrInit(func() -> Sel { Sel.register("name") })
        let appearance = unsafe { send0(win.asRaw(), *appSel) }
        if appearance.isNull() {
            return false
        }
        let nameObj = unsafe { send0(appearance, *nameSel) }
        let name = unsafe { NSString.rawToString(nameObj) }
        name.asStr().contains("Dark")
    }

    @cfg(target_os = "macos")
    public func screen(win: &Retained<NSWindow>) -> Option<Retained<NSScreen>> {
        let raw = unsafe { send0(win.asRaw(), Sel.register("screen")) }
        unsafe { Retained<NSScreen>.retain(raw) }
    }

    @cfg(target_os = "macos")
    public func close(win: &Retained<NSWindow>) {
        unsafe { sendVoid0(win.asRaw(), Sel.register("close")) }
    }
}

// ---------------------------------------------------------------------------
// NSEvent
// ---------------------------------------------------------------------------

public struct NSEvent

implement ObjcClass for NSEvent {
    func className() -> &static string { "NSEvent" }
}

implement NSEvent {
    @cfg(target_os = "macos")
    public func eventType(ev: &Retained<NSEvent>) -> uint64 {
        let sel = SEL_EVENT_TYPE.getOrInit(func() -> Sel { Sel.register("type") })
        unsafe { sendUintRet(ev.asRaw(), *sel) }
    }

    @cfg(target_os = "macos")
    public func windowRaw(ev: &Retained<NSEvent>) -> *mut c_void {
        let sel = SEL_EVENT_WINDOW.getOrInit(func() -> Sel { Sel.register("window") })
        unsafe { send0(ev.asRaw(), *sel) }
    }

    @cfg(target_os = "macos")
    public func keyCode(ev: &Retained<NSEvent>) -> uint16 {
        let sel = SEL_KEY_CODE.getOrInit(func() -> Sel { Sel.register("keyCode") })
        unsafe { sendUint16Ret(ev.asRaw(), *sel) }
    }

    @cfg(target_os = "macos")
    public func modifierFlags(ev: &Retained<NSEvent>) -> uint64 {
        let sel = SEL_MOD_FLAGS.getOrInit(func() -> Sel { Sel.register("modifierFlags") })
        unsafe { sendUintRet(ev.asRaw(), *sel) }
    }

    @cfg(target_os = "macos")
    public func isRepeat(ev: &Retained<NSEvent>) -> bool {
        let sel = SEL_IS_REPEAT.getOrInit(func() -> Sel { Sel.register("isARepeat") })
        unsafe { sendBoolRet(ev.asRaw(), *sel) }
    }

    @cfg(target_os = "macos")
    public func characters(ev: &Retained<NSEvent>) -> string {
        let sel = SEL_CHARACTERS.getOrInit(func() -> Sel { Sel.register("characters") })
        let raw = unsafe { send0(ev.asRaw(), *sel) }
        unsafe { NSString.rawToString(raw) }
    }

    @cfg(target_os = "macos")
    public func locationInWindow(ev: &Retained<NSEvent>) -> CGPoint {
        let sel = SEL_LOCATION_IN_WIN.getOrInit(func() -> Sel { Sel.register("locationInWindow") })
        unsafe { sendPointRet(ev.asRaw(), *sel) }
    }

    @cfg(target_os = "macos")
    public func buttonNumber(ev: &Retained<NSEvent>) -> uint64 {
        let sel = SEL_BUTTON_NUMBER.getOrInit(func() -> Sel { Sel.register("buttonNumber") })
        unsafe { sendUintRet(ev.asRaw(), *sel) }
    }

    @cfg(target_os = "macos")
    public func hasPreciseScrollingDeltas(ev: &Retained<NSEvent>) -> bool {
        let sel = SEL_PRECISE_SCROLL.getOrInit(func() -> Sel { Sel.register("hasPreciseScrollingDeltas") })
        unsafe { sendBoolRet(ev.asRaw(), *sel) }
    }

    @cfg(target_os = "macos")
    public func scrollingDeltaX(ev: &Retained<NSEvent>) -> float64 {
        let sel = SEL_SCROLL_DX.getOrInit(func() -> Sel { Sel.register("scrollingDeltaX") })
        unsafe { sendF64Ret(ev.asRaw(), *sel) }
    }

    @cfg(target_os = "macos")
    public func scrollingDeltaY(ev: &Retained<NSEvent>) -> float64 {
        let sel = SEL_SCROLL_DY.getOrInit(func() -> Sel { Sel.register("scrollingDeltaY") })
        unsafe { sendF64Ret(ev.asRaw(), *sel) }
    }
}

// ---------------------------------------------------------------------------
// NSScreen & NSCursor
// ---------------------------------------------------------------------------

public struct NSScreen

implement ObjcClass for NSScreen {
    func className() -> &static string { "NSScreen" }
}

implement NSScreen {
    @cfg(target_os = "macos")
    public func screens() -> Vec<Retained<NSScreen>> {
        var out: Vec<Retained<NSScreen>> = Vec.new()
        let cls = CLS_NSSCREEN.getOrInit(func() -> Class { Class.getOrPanic("NSScreen") })
        let arrRaw = unsafe { send0(cls.asRaw(), Sel.register("screens")) }
        match unsafe { Retained<NSArray>.retain(arrRaw) } {
            Some(arr) => {
                let n = NSArray.count(&arr)
                var i: uint64 = 0
                while i < n {
                    let scrRaw = NSArray.objectAtIndexRaw(&arr, i)
                    match unsafe { Retained<NSScreen>.retain(scrRaw) } {
                        Some(s) => out.push(s)
                        None => {}
                    }
                    i += 1
                }
            }
            None => {}
        }
        out
    }

    @cfg(target_os = "macos")
    public func frame(scr: &Retained<NSScreen>) -> CGRect {
        let sel = SEL_FRAME.getOrInit(func() -> Sel { Sel.register("frame") })
        unsafe { sendRectRet(scr.asRaw(), *sel) }
    }

    @cfg(target_os = "macos")
    public func backingScaleFactor(scr: &Retained<NSScreen>) -> float64 {
        let sel = SEL_SCALE.getOrInit(func() -> Sel { Sel.register("backingScaleFactor") })
        let s = unsafe { sendF64Ret(scr.asRaw(), *sel) }
        if s <= 0.0 { 1.0 } else { s }
    }

    @cfg(target_os = "macos")
    public func localizedName(scr: &Retained<NSScreen>) -> string {
        let raw = unsafe { send0(scr.asRaw(), Sel.register("localizedName")) }
        unsafe { NSString.rawToString(raw) }
    }
}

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
}

// ---------------------------------------------------------------------------
// NSPasteboard
// ---------------------------------------------------------------------------

public struct NSPasteboard

implement ObjcClass for NSPasteboard {
    func className() -> &static string { "NSPasteboard" }
}

implement NSPasteboard {
    @cfg(target_os = "macos")
    public func general() -> Option<Retained<NSPasteboard>> {
        let cls = CLS_NSPASTEBOARD.getOrInit(func() -> Class { Class.getOrPanic("NSPasteboard") })
        let raw = unsafe { send0(cls.asRaw(), Sel.register("generalPasteboard")) }
        unsafe { Retained<NSPasteboard>.retain(raw) }
    }

    @cfg(target_os = "macos")
    public func clearContents(pb: &Retained<NSPasteboard>) {
        let _ = unsafe { sendIntRet(pb.asRaw(), Sel.register("clearContents")) }
    }

    @cfg(target_os = "macos")
    public func stringForType(pb: &Retained<NSPasteboard>, uti: &string) -> Option<string> {
        let pbType = NSString.fromStr(uti)
        let raw = unsafe { sendPtr1(pb.asRaw(), Sel.register("stringForType:"), pbType.asRaw()) }
        if raw.isNull() { None } else { Some(unsafe { NSString.rawToString(raw) }) }
    }

    @cfg(target_os = "macos")
    public func setStringForType(pb: &Retained<NSPasteboard>, text: &string, uti: &string) -> bool {
        let nsText = NSString.fromStr(text)
        let pbType = NSString.fromStr(uti)
        unsafe { sendBoolPtr2(pb.asRaw(), Sel.register("setString:forType:"), nsText.asRaw(), pbType.asRaw()) }
    }
}

// ---------------------------------------------------------------------------
// NSOpenPanel / NSSavePanel / NSAlert
// ---------------------------------------------------------------------------

public struct NSFilePanel

implement ObjcClass for NSFilePanel {
    func className() -> &static string { "NSSavePanel" }
}

implement NSFilePanel {
    @cfg(target_os = "macos")
    public func openPanel(_mtm: MainThread, chooseFiles: bool, chooseDirs: bool) -> Option<Retained<NSFilePanel>> {
        let cls = CLS_NSOPENPANEL.getOrInit(func() -> Class { Class.getOrPanic("NSOpenPanel") })
        let raw = unsafe { send0(cls.asRaw(), Sel.register("openPanel")) }
        if raw.isNull() { return None }
        unsafe {
            sendVoidBool(raw, Sel.register("setCanChooseFiles:"), chooseFiles)
            sendVoidBool(raw, Sel.register("setCanChooseDirectories:"), chooseDirs)
            sendVoidBool(raw, Sel.register("setAllowsMultipleSelection:"), false)
        }
        unsafe { Retained<NSFilePanel>.retain(raw) }
    }

    @cfg(target_os = "macos")
    public func savePanel(_mtm: MainThread) -> Option<Retained<NSFilePanel>> {
        let cls = CLS_NSSAVEPANEL.getOrInit(func() -> Class { Class.getOrPanic("NSSavePanel") })
        let raw = unsafe { send0(cls.asRaw(), Sel.register("savePanel")) }
        unsafe { Retained<NSFilePanel>.retain(raw) }
    }

    @cfg(target_os = "macos")
    public func setTitle(panel: &Retained<NSFilePanel>, title: &string) {
        let ns = NSString.fromStr(title)
        unsafe { sendVoidPtr1(panel.asRaw(), Sel.register("setTitle:"), ns.asRaw()) }
    }

    @cfg(target_os = "macos")
    public func setNameFieldStringValue(panel: &Retained<NSFilePanel>, name: &string) {
        let ns = NSString.fromStr(name)
        unsafe { sendVoidPtr1(panel.asRaw(), Sel.register("setNameFieldStringValue:"), ns.asRaw()) }
    }

    @cfg(target_os = "macos")
    public func setDirectoryPath(panel: &Retained<NSFilePanel>, dir: &string) {
        match NSURL.fileUrlWithPath(dir) {
            Some(url) => unsafe { sendVoidPtr1(panel.asRaw(), Sel.register("setDirectoryURL:"), url.asRaw()) }
            None => {}
        }
    }

    @cfg(target_os = "macos")
    public func runModal(panel: &Retained<NSFilePanel>) -> Option<string> {
        let resp = unsafe { sendIntRet(panel.asRaw(), Sel.register("runModal")) }
        if resp != 1 {
            return None
        }
        let urlRaw = unsafe { send0(panel.asRaw(), Sel.register("URL")) }
        match unsafe { Retained<NSURL>.retain(urlRaw) } {
            Some(url) => {
                let p = NSURL.path(&url)
                if p.isEmpty() { None } else { Some(p) }
            }
            None => None
        }
    }
}

public struct NSAlert

implement ObjcClass for NSAlert {
    func className() -> &static string { "NSAlert" }
}

implement NSAlert {
    @cfg(target_os = "macos")
    public func new(_mtm: MainThread) -> Option<Retained<NSAlert>> {
        let cls = CLS_NSALERT.getOrInit(func() -> Class { Class.getOrPanic("NSAlert") })
        let allocSel = SEL_ALLOC.getOrInit(func() -> Sel { Sel.register("alloc") })
        let initSel = SEL_INIT.getOrInit(func() -> Sel { Sel.register("init") })
        let allocated = unsafe { send0(cls.asRaw(), *allocSel) }
        if allocated.isNull() { return None }
        let raw = unsafe { send0(allocated, *initSel) }
        unsafe { Retained<NSAlert>.fromRaw(raw) }
    }

    @cfg(target_os = "macos")
    public func setMessageText(alert: &Retained<NSAlert>, text: &string) {
        let ns = NSString.fromStr(text)
        unsafe { sendVoidPtr1(alert.asRaw(), Sel.register("setMessageText:"), ns.asRaw()) }
    }

    @cfg(target_os = "macos")
    public func setInformativeText(alert: &Retained<NSAlert>, text: &string) {
        let ns = NSString.fromStr(text)
        unsafe { sendVoidPtr1(alert.asRaw(), Sel.register("setInformativeText:"), ns.asRaw()) }
    }

    @cfg(target_os = "macos")
    public func setAlertStyle(alert: &Retained<NSAlert>, style: uint64) {
        unsafe { sendVoidUint(alert.asRaw(), Sel.register("setAlertStyle:"), style) }
    }

    @cfg(target_os = "macos")
    public func addButtonWithTitle(alert: &Retained<NSAlert>, title: &string) {
        let ns = NSString.fromStr(title)
        let _ = unsafe { sendPtr1(alert.asRaw(), Sel.register("addButtonWithTitle:"), ns.asRaw()) }
    }

    /// Runs the modal alert and returns `true` if the first button was clicked.
    @cfg(target_os = "macos")
    public func runModal(alert: &Retained<NSAlert>) -> int64 {
        unsafe { sendIntRet(alert.asRaw(), Sel.register("runModal")) }
    }
}

// ---------------------------------------------------------------------------
// More constants
// ---------------------------------------------------------------------------

public const NS_APPLICATION_ACTIVATION_POLICY_REGULAR: int64 = 0
public const NS_APPLICATION_ACTIVATION_POLICY_ACCESSORY: int64 = 1
public const NS_APPLICATION_ACTIVATION_POLICY_PROHIBITED: int64 = 2

public const NS_TERMINATE_CANCEL: uint64 = 0
public const NS_TERMINATE_NOW: uint64 = 1

public const NS_EVENT_MOD_CAPS_LOCK: uint64 = 1 << 16
public const NS_EVENT_MOD_NUMERIC_PAD: uint64 = 1 << 21
public const NS_EVENT_MOD_FUNCTION: uint64 = 1 << 23

public const NS_EVENT_PHASE_NONE: uint64 = 0
public const NS_EVENT_PHASE_BEGAN: uint64 = 1
public const NS_EVENT_PHASE_STATIONARY: uint64 = 2
public const NS_EVENT_PHASE_CHANGED: uint64 = 4
public const NS_EVENT_PHASE_ENDED: uint64 = 8
public const NS_EVENT_PHASE_CANCELLED: uint64 = 16
public const NS_EVENT_PHASE_MAY_BEGIN: uint64 = 32

public const NS_EVENT_SUBTYPE_TABLET_POINT: int64 = 1

public const NS_TRACKING_MOUSE_ENTERED_AND_EXITED: uint64 = 0x01
public const NS_TRACKING_MOUSE_MOVED: uint64 = 0x02
public const NS_TRACKING_ACTIVE_ALWAYS: uint64 = 0x80
public const NS_TRACKING_IN_VISIBLE_RECT: uint64 = 0x200

public const NS_WINDOW_OCCLUSION_STATE_VISIBLE: uint64 = 1 << 1

public const NS_DRAG_OPERATION_NONE: uint64 = 0
public const NS_DRAG_OPERATION_COPY: uint64 = 1

public const NS_MODAL_RESPONSE_OK: int64 = 1
public const NS_ALERT_FIRST_BUTTON_RETURN: int64 = 1000

// ---------------------------------------------------------------------------
// NSApplication: delegate, menus, appearance
// ---------------------------------------------------------------------------

implement NSApplication {
    @cfg(target_os = "macos")
    public func setDelegate(app: &Retained<NSApplication>, delegate: *mut c_void) {
        unsafe { sendVoidPtr1(app.asRaw(), Sel.register("setDelegate:"), delegate) }
    }

    @cfg(target_os = "macos")
    public func setMainMenu(app: &Retained<NSApplication>, menu: &Retained<NSMenu>) {
        unsafe { sendVoidPtr1(app.asRaw(), Sel.register("setMainMenu:"), menu.asRaw()) }
    }

    @cfg(target_os = "macos")
    public func mainMenuRaw(app: &Retained<NSApplication>) -> *mut c_void {
        unsafe { send0(app.asRaw(), Sel.register("mainMenu")) }
    }

    /// True if the app's effective appearance is a dark one.
    @cfg(target_os = "macos")
    public func isDarkAppearance(app: &Retained<NSApplication>) -> bool {
        appearanceIsDark(unsafe { send0(app.asRaw(), Sel.register("effectiveAppearance")) })
    }

    /// Posts an `ApplicationDefined` event with `subtype`, so
    /// `nextEventMatchingMask:` returns it. Call on the main thread.
    @cfg(target_os = "macos")
    public func postApplicationEvent(app: &Retained<NSApplication>, subtype: int16, atStart: bool) {
        let evCls = CLS_NSEVENT.getOrInit(func() -> Class { Class.getOrPanic("NSEvent") })
        let otherSel = SEL_OTHER_EVENT.getOrInit(func() -> Sel {
            Sel.register("otherEventWithType:location:modifierFlags:timestamp:windowNumber:context:subtype:data1:data2:")
        })
        let evRaw = unsafe {
            cMsgOtherEvent(evCls.asRaw(), otherSel.asRaw(), NS_EVENT_APPLICATION_DEFINED, CGPoint.zero(), 0, 0.0, 0, nullMut<c_void>(), subtype, 0, 0)
        }
        if !evRaw.isNull() {
            let postSel = SEL_POST_EVENT.getOrInit(func() -> Sel { Sel.register("postEvent:atStart:") })
            let start: uint8 = if atStart { 1 } else { 0 }
            unsafe { cMsgPostEvent(app.asRaw(), postSel.asRaw(), evRaw, start) }
        }
    }
}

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

// ---------------------------------------------------------------------------
// NSMenu and NSMenuItem
// ---------------------------------------------------------------------------

public struct NSMenu

implement ObjcClass for NSMenu {
    func className() -> &static string { "NSMenu" }
}

implement NSMenu {
    @cfg(target_os = "macos")
    public func new(title: &string) -> Retained<NSMenu> {
        let cls = Class.getOrPanic("NSMenu")
        let allocated = unsafe { send0(cls.asRaw(), Sel.register("alloc")) }
        let ns = NSString.fromStr(title)
        let raw = unsafe { sendPtr1(allocated, Sel.register("initWithTitle:"), ns.asRaw()) }
        unsafe { Retained<NSMenu>.fromRaw(raw).unwrap() }
    }

    @cfg(target_os = "macos")
    public func addItem(menu: &Retained<NSMenu>, item: &Retained<NSMenuItem>) {
        unsafe { sendVoidPtr1(menu.asRaw(), Sel.register("addItem:"), item.asRaw()) }
    }
}

public struct NSMenuItem

implement ObjcClass for NSMenuItem {
    func className() -> &static string { "NSMenuItem" }
}

implement NSMenuItem {
    /// A menu item that sends `action` up the responder chain, with a
    /// Command-key equivalent (`""` for none).
    @cfg(target_os = "macos")
    public func new(title: &string, action: Option<Sel>, keyEquivalent: &string) -> Retained<NSMenuItem> {
        let cls = Class.getOrPanic("NSMenuItem")
        let allocated = unsafe { send0(cls.asRaw(), Sel.register("alloc")) }
        let nsTitle = NSString.fromStr(title)
        let nsKey = NSString.fromStr(keyEquivalent)
        let actionRaw = match action {
            Some(a) => a.asRaw()
            None => nullMut<c_void>()
        }
        let raw = unsafe {
            sendPtr3(allocated, Sel.register("initWithTitle:action:keyEquivalent:"), nsTitle.asRaw(), actionRaw, nsKey.asRaw())
        }
        unsafe { Retained<NSMenuItem>.fromRaw(raw).unwrap() }
    }

    @cfg(target_os = "macos")
    public func separator() -> Retained<NSMenuItem> {
        let cls = Class.getOrPanic("NSMenuItem")
        let raw = unsafe { send0(cls.asRaw(), Sel.register("separatorItem")) }
        unsafe { Retained<NSMenuItem>.retain(raw).unwrap() }
    }

    @cfg(target_os = "macos")
    public func setSubmenu(item: &Retained<NSMenuItem>, menu: &Retained<NSMenu>) {
        unsafe { sendVoidPtr1(item.asRaw(), Sel.register("setSubmenu:"), menu.asRaw()) }
    }

    /// Sets the key-equivalent modifier mask (`NS_EVENT_MOD_*`).
    @cfg(target_os = "macos")
    public func setKeyEquivalentModifierMask(item: &Retained<NSMenuItem>, mask: uint64) {
        unsafe { sendVoidUint(item.asRaw(), Sel.register("setKeyEquivalentModifierMask:"), mask) }
    }
}

// ---------------------------------------------------------------------------
// NSWindow: delegate, frames, state
// ---------------------------------------------------------------------------

implement NSWindow {
    @cfg(target_os = "macos")
    public func setDelegate(win: &Retained<NSWindow>, delegate: *mut c_void) {
        unsafe { sendVoidPtr1(win.asRaw(), Sel.register("setDelegate:"), delegate) }
    }

    @cfg(target_os = "macos")
    public func setContentView(win: &Retained<NSWindow>, view: &Retained<NSView>) {
        unsafe { sendVoidPtr1(win.asRaw(), Sel.register("setContentView:"), view.asRaw()) }
    }

    @cfg(target_os = "macos")
    public func makeFirstResponder(win: &Retained<NSWindow>, view: &Retained<NSView>) -> bool {
        unsafe { sendBoolPtr2(win.asRaw(), Sel.register("makeFirstResponder:"), view.asRaw(), nullMut<c_void>()) }
    }

    /// The content rectangle (inside the title bar) for a frame rectangle.
    @cfg(target_os = "macos")
    public func contentRectForFrameRect(win: &Retained<NSWindow>, frame: CGRect) -> CGRect {
        unsafe { sendRectRect(win.asRaw(), Sel.register("contentRectForFrameRect:"), frame) }
    }

    /// Moves the window so its frame's top-left corner is at `point`
    /// (screen coordinates, origin bottom-left).
    @cfg(target_os = "macos")
    public func setFrameTopLeftPoint(win: &Retained<NSWindow>, point: CGPoint) {
        unsafe { sendVoidPoint(win.asRaw(), Sel.register("setFrameTopLeftPoint:"), point) }
    }

    @cfg(target_os = "macos")
    public func isMiniaturized(win: &Retained<NSWindow>) -> bool {
        unsafe { sendBoolRet(win.asRaw(), Sel.register("isMiniaturized")) }
    }

    @cfg(target_os = "macos")
    public func occlusionState(win: &Retained<NSWindow>) -> uint64 {
        unsafe { sendUintRet(win.asRaw(), Sel.register("occlusionState")) }
    }

    @cfg(target_os = "macos")
    public func orderFront(win: &Retained<NSWindow>) {
        unsafe { sendVoidPtr1(win.asRaw(), Sel.register("orderFront:"), nullMut<c_void>()) }
    }

    /// Sets the window's appearance by name (`"NSAppearanceNameDarkAqua"`,
    /// `"NSAppearanceNameAqua"`), or `None` to follow the system.
    @cfg(target_os = "macos")
    public func setAppearanceNamed(win: &Retained<NSWindow>, name: Option<&string>) {
        let appearance = match name {
            Some(n) => {
                let ns = NSString.fromStr(n)
                unsafe { sendPtr1(Class.getOrPanic("NSAppearance").asRaw(), Sel.register("appearanceNamed:"), ns.asRaw()) }
            }
            None => nullMut<c_void>()
        }
        unsafe { sendVoidPtr1(win.asRaw(), Sel.register("setAppearance:"), appearance) }
    }

    /// Keeps `child` above `win` and moves it with `win` (`addChildWindow:ordered:`).
    @cfg(target_os = "macos")
    public func addChildWindow(win: &Retained<NSWindow>, child: &Retained<NSWindow>) {
        unsafe { sendVoidPtrInt(win.asRaw(), Sel.register("addChildWindow:ordered:"), child.asRaw(), 1) }
    }

    /// Registers the window's content view as a drop target for files.
    @cfg(target_os = "macos")
    public func registerForFileDrops(win: &Retained<NSWindow>) {
        let types = NSArray.fromStrings(&[String.from("public.file-url")])
        unsafe { sendVoidPtr1(win.asRaw(), Sel.register("registerForDraggedTypes:"), types.asRaw()) }
    }
}

// ---------------------------------------------------------------------------
// NSView: custom subclasses, tracking areas, display links
// ---------------------------------------------------------------------------

implement NSView {
    /// `[[cls alloc] initWithFrame:frame]` for an `NSView` subclass.
    @cfg(target_os = "macos")
    public func newOfClass(cls: Class, frame: CGRect) -> Option<Retained<NSView>> {
        let allocated = unsafe { send0(cls.asRaw(), Sel.register("alloc")) }
        if allocated.isNull() {
            return None
        }
        let raw = unsafe { sendPtrRect(allocated, Sel.register("initWithFrame:"), frame) }
        unsafe { Retained<NSView>.fromRaw(raw) }
    }

    @cfg(target_os = "macos")
    public func bounds(view: &Retained<NSView>) -> CGRect {
        unsafe { sendRectRet(view.asRaw(), Sel.register("bounds")) }
    }

    /// Converts a window-space point (from `NSEvent.locationInWindow`) into
    /// this view's coordinates.
    @cfg(target_os = "macos")
    public func convertPointFromWindow(view: &Retained<NSView>, point: CGPoint) -> CGPoint {
        unsafe { sendPointPointPtr(view.asRaw(), Sel.register("convertPoint:fromView:"), point, nullMut<c_void>()) }
    }

    /// Adds a tracking area covering the visible rect that reports enter,
    /// exit and moves to the view, even when the window isn't key.
    @cfg(target_os = "macos")
    public func addMouseTracking(view: &Retained<NSView>) {
        let cls = Class.getOrPanic("NSTrackingArea")
        let allocated = unsafe { send0(cls.asRaw(), Sel.register("alloc")) }
        let options = NS_TRACKING_MOUSE_ENTERED_AND_EXITED | NS_TRACKING_MOUSE_MOVED
            | NS_TRACKING_ACTIVE_ALWAYS | NS_TRACKING_IN_VISIBLE_RECT
        let area = unsafe {
            sendPtrRectUintPtrPtr(allocated, Sel.register("initWithRect:options:owner:userInfo:"), CGRect.zero(), options, view.asRaw(), nullMut<c_void>())
        }
        if !area.isNull() {
            unsafe { sendVoidPtr1(view.asRaw(), Sel.register("addTrackingArea:"), area) }
            unsafe { send0(area, Sel.register("release")) }
        }
    }

    /// `-[NSView displayLinkWithTarget:selector:]` (macOS 14+): a display link
    /// that follows the view's screen. `None` on older systems.
    @cfg(target_os = "macos")
    public func displayLink(view: &Retained<NSView>, target: *mut c_void, sel: Sel) -> Option<Retained<CADisplayLink>> {
        let make = Sel.register("displayLinkWithTarget:selector:")
        if !unsafe { objcRespondsTo(view.asRaw(), make) } {
            return None
        }
        let raw = unsafe { sendPtr2(view.asRaw(), make, target, sel.asRaw()) }
        unsafe { Retained<CADisplayLink>.retain(raw) }
    }

    @cfg(target_os = "macos")
    public func isDarkAppearance(view: &Retained<NSView>) -> bool {
        appearanceIsDark(unsafe { send0(view.asRaw(), Sel.register("effectiveAppearance")) })
    }
}

@cfg(target_os = "macos")
unsafe func objcRespondsTo(obj: *mut c_void, sel: Sel) -> bool {
    unsafe { sendBoolPtr2(obj, Sel.register("respondsToSelector:"), sel.asRaw(), nullMut<c_void>()) }
}

// ---------------------------------------------------------------------------
// NSEvent: more accessors
// ---------------------------------------------------------------------------

implement NSEvent {
    /// `charactersIgnoringModifiers`: the key's character without Shift
    /// or Option applied, as layouts map it.
    @cfg(target_os = "macos")
    public func charactersIgnoringModifiers(ev: &Retained<NSEvent>) -> string {
        let raw = unsafe { send0(ev.asRaw(), Sel.register("charactersIgnoringModifiers")) }
        unsafe { NSString.rawToString(raw) }
    }

    @cfg(target_os = "macos")
    public func phase(ev: &Retained<NSEvent>) -> uint64 {
        unsafe { sendUintRet(ev.asRaw(), Sel.register("phase")) }
    }

    @cfg(target_os = "macos")
    public func momentumPhase(ev: &Retained<NSEvent>) -> uint64 {
        unsafe { sendUintRet(ev.asRaw(), Sel.register("momentumPhase")) }
    }

    /// Unaccelerated motion since the last event, in points.
    @cfg(target_os = "macos")
    public func deltaX(ev: &Retained<NSEvent>) -> float64 {
        unsafe { sendF64Ret(ev.asRaw(), Sel.register("deltaX")) }
    }

    @cfg(target_os = "macos")
    public func deltaY(ev: &Retained<NSEvent>) -> float64 {
        unsafe { sendF64Ret(ev.asRaw(), Sel.register("deltaY")) }
    }

    @cfg(target_os = "macos")
    public func pressure(ev: &Retained<NSEvent>) -> float32 {
        unsafe { sendF32Ret(ev.asRaw(), Sel.register("pressure")) }
    }

    @cfg(target_os = "macos")
    public func subtype(ev: &Retained<NSEvent>) -> int64 {
        unsafe { sendIntRet(ev.asRaw(), Sel.register("subtype")) }
    }
}

// ---------------------------------------------------------------------------
// NSScreen and NSCursor additions
// ---------------------------------------------------------------------------

implement NSScreen {
    /// The screen's maximum refresh rate in hertz (`maximumFramesPerSecond`).
    @cfg(target_os = "macos")
    public func maximumFramesPerSecond(scr: &Retained<NSScreen>) -> int64 {
        unsafe { sendIntRet(scr.asRaw(), Sel.register("maximumFramesPerSecond")) }
    }
}

implement NSCursor {
    /// Moves the pointer to `point` in global display coordinates (origin at
    /// the top-left of the primary display).
    @cfg(target_os = "macos")
    public func warp(point: CGPoint) -> bool {
        unsafe { CGWarpMouseCursorPosition(point) == 0 }
    }

    /// Detaches (`false`) or reattaches (`true`) the pointer from mouse
    /// movement. While detached, the pointer stays put and only deltas arrive.
    @cfg(target_os = "macos")
    public func setAssociatedWithMouse(connected: bool) -> bool {
        let v: uint8 = if connected { 1 } else { 0 }
        unsafe { CGAssociateMouseAndMouseCursorPosition(v) == 0 }
    }
}

// ---------------------------------------------------------------------------
// Panels and alerts: multiple selection, file types, sheets
// ---------------------------------------------------------------------------

implement NSFilePanel {
    @cfg(target_os = "macos")
    public func setAllowsMultipleSelection(panel: &Retained<NSFilePanel>, multiple: bool) {
        unsafe { sendVoidBool(panel.asRaw(), Sel.register("setAllowsMultipleSelection:"), multiple) }
    }

    @cfg(target_os = "macos")
    public func setCanCreateDirectories(panel: &Retained<NSFilePanel>, can: bool) {
        unsafe { sendVoidBool(panel.asRaw(), Sel.register("setCanCreateDirectories:"), can) }
    }

    /// Limits choices to these file extensions (`setAllowedFileTypes:`).
    @cfg(target_os = "macos")
    public func setAllowedExtensions(panel: &Retained<NSFilePanel>, extensions: &[string]) {
        let arr = NSArray.fromStrings(extensions)
        unsafe { sendVoidPtr1(panel.asRaw(), Sel.register("setAllowedFileTypes:"), arr.asRaw()) }
    }

    /// The chosen paths after an OK response: every URL of an open panel,
    /// or the one URL of a save panel.
    @cfg(target_os = "macos")
    public func chosenPaths(panel: &Retained<NSFilePanel>) -> Vec<string> {
        var out: Vec<string> = Vec.new()
        let urlsSel = Sel.register("URLs")
        if unsafe { objcRespondsTo(panel.asRaw(), urlsSel) } {
            let arrRaw = unsafe { send0(panel.asRaw(), urlsSel) }
            match unsafe { Retained<NSArray>.retain(arrRaw) } {
                Some(arr) => {
                    let n = NSArray.count(&arr)
                    var i: uint64 = 0
                    while i < n {
                        match unsafe { Retained<NSURL>.retain(NSArray.objectAtIndexRaw(&arr, i)) } {
                            Some(url) => out.push(NSURL.path(&url))
                            None => {}
                        }
                        i += 1
                    }
                }
                None => {}
            }
            return out
        }
        let urlRaw = unsafe { send0(panel.asRaw(), Sel.register("URL")) }
        match unsafe { Retained<NSURL>.retain(urlRaw) } {
            Some(url) => out.push(NSURL.path(&url))
            None => {}
        }
        out
    }

    /// Runs the panel app-modally and returns the `NSModalResponse`.
    @cfg(target_os = "macos")
    public func runModalResponse(panel: &Retained<NSFilePanel>) -> int64 {
        unsafe { sendIntRet(panel.asRaw(), Sel.register("runModal")) }
    }

    /// Shows the panel as a sheet on `win`; `handler` is a
    /// `void (^)(NSModalResponse)` block.
    @cfg(target_os = "macos")
    public func beginSheet(panel: &Retained<NSFilePanel>, win: &Retained<NSWindow>, handler: &Block) {
        unsafe { sendVoidPtr2(panel.asRaw(), Sel.register("beginSheetModalForWindow:completionHandler:"), win.asRaw(), handler.asRaw()) }
    }

    /// Shows the panel modelessly; `handler` is a `void (^)(NSModalResponse)` block.
    @cfg(target_os = "macos")
    public func begin(panel: &Retained<NSFilePanel>, handler: &Block) {
        unsafe { sendVoidPtr1(panel.asRaw(), Sel.register("beginWithCompletionHandler:"), handler.asRaw()) }
    }
}

implement NSAlert {
    /// Shows the alert as a sheet on `win`; `handler` is a
    /// `void (^)(NSModalResponse)` block.
    @cfg(target_os = "macos")
    public func beginSheet(alert: &Retained<NSAlert>, win: &Retained<NSWindow>, handler: &Block) {
        unsafe { sendVoidPtr2(alert.asRaw(), Sel.register("beginSheetModalForWindow:completionHandler:"), win.asRaw(), handler.asRaw()) }
    }
}

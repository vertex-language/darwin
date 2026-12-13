// `NSApplication`: the shared app, its event loop, activation, delegate,
// menus and appearance.

package appkit

import { nullMut } from "ptr"
import { OnceLock } from "sync"
import {
    ObjcClass, Retained, MainThread, Class, Sel, send0, sendVoid0, sendVoidPtr1, sendVoidBool,
    sendVoidInt,
} from "darwin/objc"
import { CGPoint } from "darwin/coregraphics"
import { NSString, NSDate } from "darwin/foundation"

@cfg(target_os = "macos")
@link(name = "AppKit", kind = "framework")
unsafe extern "C" {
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

public const NS_APPLICATION_ACTIVATION_POLICY_REGULAR: int64 = 0

public const NS_APPLICATION_ACTIVATION_POLICY_ACCESSORY: int64 = 1

public const NS_APPLICATION_ACTIVATION_POLICY_PROHIBITED: int64 = 2

public const NS_TERMINATE_CANCEL: uint64 = 0

public const NS_TERMINATE_NOW: uint64 = 1

@cfg(target_os = "macos")
static CLS_NSAPP: OnceLock<Class> = OnceLock.new()

@cfg(target_os = "macos")
static CLS_NSEVENT: OnceLock<Class> = OnceLock.new()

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

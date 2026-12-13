// `NSEvent`: event types, modifiers, phases and accessors.

package appkit

import { OnceLock } from "sync"
import {
    ObjcClass, Retained, Sel, send0, sendBoolRet, sendIntRet, sendUintRet, sendUint16Ret,
    sendF64Ret, sendPointRet, sendF32Ret,
} from "darwin/objc"
import { CGPoint } from "darwin/coregraphics"
import { NSString } from "darwin/foundation"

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

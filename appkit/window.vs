// `NSWindow`: style, frame, state, delegate and child windows.

package appkit

import { nullMut } from "ptr"
import { OnceLock } from "sync"
import {
    ObjcClass, Retained, MainThread, Class, Sel, send0, sendVoid0, sendPtr1, sendVoidPtr1,
    sendBoolPtr2, sendBoolRet, sendVoidBool, sendUintRet, sendVoidUint, sendF64Ret, sendSize,
    sendRectRet, sendVoidPoint, sendRectRect, sendVoidPtrInt,
} from "darwin/objc"
import { CGPoint, CGSize, CGRect } from "darwin/coregraphics"
import { NSString, NSArray } from "darwin/foundation"

@cfg(target_os = "macos")
@link(name = "AppKit", kind = "framework")
unsafe extern "C" {
    @linkName("objc_msgSend")
    func cMsgInitWindow(obj: *mut c_void, sel: *mut c_void, rect: CGRect, style: uint64, backing: uint64, deferFlag: uint8) -> *mut c_void
}

public const NS_WINDOW_STYLE_BORDERLESS: uint64 = 0

public const NS_WINDOW_STYLE_TITLED: uint64 = 1

public const NS_WINDOW_STYLE_CLOSABLE: uint64 = 2

public const NS_WINDOW_STYLE_MINIATURIZABLE: uint64 = 4

public const NS_WINDOW_STYLE_RESIZABLE: uint64 = 8

public const NS_WINDOW_STYLE_FULLSCREEN: uint64 = 16384

public const NS_BACKING_STORE_BUFFERED: uint64 = 2

public const NS_WINDOW_OCCLUSION_STATE_VISIBLE: uint64 = 1 << 1

@cfg(target_os = "macos")
static CLS_NSWINDOW: OnceLock<Class> = OnceLock.new()

@cfg(target_os = "macos")
static CLS_NSCOLOR: OnceLock<Class> = OnceLock.new()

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

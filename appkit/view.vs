// `NSView`: content views, custom subclasses, tracking areas, layers and
// display links.

package appkit

import { nullMut } from "ptr"
import {
    ObjcClass, Retained, Class, Sel, send0, sendVoidPtr1, sendVoidBool, sendRectRet, sendPtr2,
    sendPtrRect, sendPointPointPtr, sendPtrRectUintPtrPtr,
} from "darwin/objc"
import { CGPoint, CGRect } from "darwin/coregraphics"
import { CAMetalLayer, CADisplayLink } from "darwin/quartzcore"

public const NS_TRACKING_MOUSE_ENTERED_AND_EXITED: uint64 = 0x01

public const NS_TRACKING_MOUSE_MOVED: uint64 = 0x02

public const NS_TRACKING_ACTIVE_ALWAYS: uint64 = 0x80

public const NS_TRACKING_IN_VISIBLE_RECT: uint64 = 0x200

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

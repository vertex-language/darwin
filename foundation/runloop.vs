// `NSRunLoop` and its modes.

package foundation

import { ObjcClass, Retained, Class, Sel, send0 } from "darwin/objc"

@cfg(any(target_os = "macos", target_os = "ios"))
@link(name = "Foundation", kind = "framework")
unsafe extern "C" {
    @linkName("NSRunLoopCommonModes")
    static NS_RUN_LOOP_COMMON_MODES: *mut c_void
    @linkName("NSDefaultRunLoopMode")
    static NS_DEFAULT_RUN_LOOP_MODE: *mut c_void
}

/// `NSRunLoop`: just what's needed to schedule work on the main run loop.
public struct NSRunLoop

implement ObjcClass for NSRunLoop {
    func className() -> &static string { "NSRunLoop" }
}

implement NSRunLoop {
    /// The main thread's run loop (`+[NSRunLoop mainRunLoop]`), unretained.
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func mainRaw() -> *mut c_void {
        let cls = Class.getOrPanic("NSRunLoop")
        unsafe { send0(cls.asRaw(), Sel.register("mainRunLoop")) }
    }

    /// `NSRunLoopCommonModes`: the default, event-tracking and modal-panel
    /// modes together, so work still runs during live resize and modal panels.
    ///
    /// This must be Foundation's own constant: CFRunLoop recognizes the
    /// common modes by pointer, and an equal string made at run time names an
    /// ordinary mode that never runs.
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func commonModes() -> Retained<NSString> {
        unsafe { Retained<NSString>.retain(NS_RUN_LOOP_COMMON_MODES) }.unwrap()
    }

    /// `NSDefaultRunLoopMode`.
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func defaultMode() -> Retained<NSString> {
        unsafe { Retained<NSString>.retain(NS_DEFAULT_RUN_LOOP_MODE) }.unwrap()
    }
}

// `NSScreen`: displays, their frames, scale and refresh rate.

package appkit

import { OnceLock } from "sync"
import {
    ObjcClass, Retained, Class, Sel, send0, sendIntRet, sendF64Ret, sendRectRet,
} from "darwin/objc"
import { CGRect } from "darwin/coregraphics"
import { NSString, NSArray } from "darwin/foundation"

@cfg(target_os = "macos")
static CLS_NSSCREEN: OnceLock<Class> = OnceLock.new()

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

    /// The screen's maximum refresh rate in hertz (`maximumFramesPerSecond`).
    @cfg(target_os = "macos")
    public func maximumFramesPerSecond(scr: &Retained<NSScreen>) -> int64 {
        unsafe { sendIntRet(scr.asRaw(), Sel.register("maximumFramesPerSecond")) }
    }
}

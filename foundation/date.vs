// `NSDate`: points in time, as AppKit's event waits take them.

package foundation

import { OnceLock } from "sync"
import { ObjcClass, Retained, Class, Sel, send0, sendPtrF64 } from "darwin/objc"

@cfg(any(target_os = "macos", target_os = "ios"))
static CLS_NSDATE: OnceLock<Class> = OnceLock.new()

@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_DISTANT_PAST: OnceLock<Sel> = OnceLock.new()

@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_DISTANT_FUTURE: OnceLock<Sel> = OnceLock.new()

@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_DATE_INTERVAL: OnceLock<Sel> = OnceLock.new()

public struct NSDate

implement ObjcClass for NSDate {
    func className() -> &static string { "NSDate" }
}

implement NSDate {
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func distantPast() -> Retained<NSDate> {
        let cls = CLS_NSDATE.getOrInit(func() -> Class { Class.getOrPanic("NSDate") })
        let sel = SEL_DISTANT_PAST.getOrInit(func() -> Sel { Sel.register("distantPast") })
        let raw = unsafe { send0(cls.asRaw(), *sel) }
        unsafe { Retained<NSDate>.retain(raw).unwrap() }
    }

    @cfg(any(target_os = "macos", target_os = "ios"))
    public func distantFuture() -> Retained<NSDate> {
        let cls = CLS_NSDATE.getOrInit(func() -> Class { Class.getOrPanic("NSDate") })
        let sel = SEL_DISTANT_FUTURE.getOrInit(func() -> Sel { Sel.register("distantFuture") })
        let raw = unsafe { send0(cls.asRaw(), *sel) }
        unsafe { Retained<NSDate>.retain(raw).unwrap() }
    }

    @cfg(any(target_os = "macos", target_os = "ios"))
    public func withTimeIntervalSinceNow(secs: float64) -> Retained<NSDate> {
        let cls = CLS_NSDATE.getOrInit(func() -> Class { Class.getOrPanic("NSDate") })
        let sel = SEL_DATE_INTERVAL.getOrInit(func() -> Sel { Sel.register("dateWithTimeIntervalSinceNow:") })
        let raw = unsafe { sendPtrF64(cls.asRaw(), *sel, secs) }
        unsafe { Retained<NSDate>.retain(raw).unwrap() }
    }
}

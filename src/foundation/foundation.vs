// Typed bindings for Apple's Foundation framework (`objc/foundation`).

package foundation

import { OnceLock } from "sync"
import { cStringBytes, cStrToString } from "io"
import {
    ObjcClass, Retained, Class, Sel,
    send0, sendPtr1, sendCStr1, sendCStrRet, sendUintRet, sendPtrUint1, sendPtrF64,
    sendVoidPtr1, sendBoolRet,
} from "objc"

@cfg(any(target_os = "macos", target_os = "ios"))
@link(name = "Foundation", kind = "framework")
unsafe extern "C" {
    @linkName("NSRunLoopCommonModes")
    static NS_RUN_LOOP_COMMON_MODES: *mut c_void
    @linkName("NSDefaultRunLoopMode")
    static NS_DEFAULT_RUN_LOOP_MODE: *mut c_void
}

// ---------------------------------------------------------------------------
// NSString
// ---------------------------------------------------------------------------

public struct NSString

implement ObjcClass for NSString {
    func className() -> &static string { "NSString" }
}

@cfg(any(target_os = "macos", target_os = "ios"))
static CLS_NSSTRING: OnceLock<Class> = OnceLock.new()
@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_STRING_UTF8: OnceLock<Sel> = OnceLock.new()
@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_UTF8_STRING: OnceLock<Sel> = OnceLock.new()

implement NSString {
    /// Creates an owned `Retained<NSString>` from a UTF-8 Vertex string.
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func fromStr(text: &string) -> Retained<NSString> {
        let cls = CLS_NSSTRING.getOrInit(func() -> Class { Class.getOrPanic("NSString") })
        let sel = SEL_STRING_UTF8.getOrInit(func() -> Sel { Sel.register("stringWithUTF8String:") })
        let bytes = cStringBytes(text)
        let raw = unsafe { sendCStr1(cls.asRaw(), *sel, bytes.asPtr()) }
        unsafe { Retained<NSString>.retain(raw).unwrap() }
    }

    /// Copies the contents of a raw `NSString*` (or returns `""` if null) into a Vertex `string`.
    @cfg(any(target_os = "macos", target_os = "ios"))
    public unsafe func rawToString(raw: *mut c_void) -> string {
        if raw.isNull() {
            return String.new()
        }
        let sel = SEL_UTF8_STRING.getOrInit(func() -> Sel { Sel.register("UTF8String") })
        let ptr = unsafe { sendCStrRet(raw, *sel) }
        if ptr.isNull() { String.new() } else { unsafe { cStrToString(ptr) } }
    }

    @cfg(any(target_os = "macos", target_os = "ios"))
    public func toString(s: &Retained<NSString>) -> string {
        unsafe { NSString.rawToString(s.asRaw()) }
    }
}

// ---------------------------------------------------------------------------
// NSDate
// ---------------------------------------------------------------------------

public struct NSDate

implement ObjcClass for NSDate {
    func className() -> &static string { "NSDate" }
}

@cfg(any(target_os = "macos", target_os = "ios"))
static CLS_NSDATE: OnceLock<Class> = OnceLock.new()
@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_DISTANT_PAST: OnceLock<Sel> = OnceLock.new()
@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_DISTANT_FUTURE: OnceLock<Sel> = OnceLock.new()
@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_DATE_INTERVAL: OnceLock<Sel> = OnceLock.new()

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

// ---------------------------------------------------------------------------
// NSURL
// ---------------------------------------------------------------------------

public struct NSURL

implement ObjcClass for NSURL {
    func className() -> &static string { "NSURL" }
}

@cfg(any(target_os = "macos", target_os = "ios"))
static CLS_NSURL: OnceLock<Class> = OnceLock.new()
@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_FILE_URL_PATH: OnceLock<Sel> = OnceLock.new()
@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_URL_PATH: OnceLock<Sel> = OnceLock.new()

implement NSURL {
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func fileUrlWithPath(path: &string) -> Option<Retained<NSURL>> {
        let cls = CLS_NSURL.getOrInit(func() -> Class { Class.getOrPanic("NSURL") })
        let sel = SEL_FILE_URL_PATH.getOrInit(func() -> Sel { Sel.register("fileURLWithPath:") })
        let ns = NSString.fromStr(path)
        let raw = unsafe { sendPtr1(cls.asRaw(), *sel, ns.asRaw()) }
        unsafe { Retained<NSURL>.retain(raw) }
    }

    @cfg(any(target_os = "macos", target_os = "ios"))
    public func path(url: &Retained<NSURL>) -> string {
        let sel = SEL_URL_PATH.getOrInit(func() -> Sel { Sel.register("path") })
        let raw = unsafe { send0(url.asRaw(), *sel) }
        unsafe { NSString.rawToString(raw) }
    }
}

// ---------------------------------------------------------------------------
// NSArray
// ---------------------------------------------------------------------------

public struct NSArray

implement ObjcClass for NSArray {
    func className() -> &static string { "NSArray" }
}

@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_COUNT: OnceLock<Sel> = OnceLock.new()
@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_OBJECT_AT: OnceLock<Sel> = OnceLock.new()

implement NSArray {
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func count(arr: &Retained<NSArray>) -> uint64 {
        let sel = SEL_COUNT.getOrInit(func() -> Sel { Sel.register("count") })
        unsafe { sendUintRet(arr.asRaw(), *sel) }
    }

    @cfg(any(target_os = "macos", target_os = "ios"))
    public func objectAtIndexRaw(arr: &Retained<NSArray>, index: uint64) -> *mut c_void {
        let sel = SEL_OBJECT_AT.getOrInit(func() -> Sel { Sel.register("objectAtIndex:") })
        unsafe { sendPtrUint1(arr.asRaw(), *sel, index) }
    }
}

implement NSArray {
    /// Builds an `NSArray` of the given objects (each retained by the array).
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func fromRaws(objects: &[*mut c_void]) -> Retained<NSArray> {
        let cls = Class.getOrPanic("NSMutableArray")
        let raw = unsafe { send0(cls.asRaw(), Sel.register("array")) }
        let add = Sel.register("addObject:")
        var i: uint = 0
        while i < objects.len() {
            unsafe { sendVoidPtr1(raw, add, objects[i]) }
            i += 1
        }
        unsafe { Retained<NSArray>.retain(raw).unwrap() }
    }

    /// Builds an `NSArray` of `NSString`s.
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func fromStrings(items: &[string]) -> Retained<NSArray> {
        var keep: Vec<Retained<NSString>> = Vec.withCapacity(items.len())
        var raws: Vec<*mut c_void> = Vec.withCapacity(items.len())
        var i: uint = 0
        while i < items.len() {
            let ns = NSString.fromStr(items[i].asStr())
            raws.push(ns.asRaw())
            keep.push(ns)
            i += 1
        }
        NSArray.fromRaws(raws.asSlice())
    }
}

implement NSURL {
    /// The URL as a string (`absoluteString`).
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func absoluteString(url: &Retained<NSURL>) -> string {
        let raw = unsafe { send0(url.asRaw(), Sel.register("absoluteString")) }
        unsafe { NSString.rawToString(raw) }
    }

    /// True for a `file:` URL.
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func isFileUrl(url: &Retained<NSURL>) -> bool {
        unsafe { sendBoolRet(url.asRaw(), Sel.register("isFileURL")) }
    }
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

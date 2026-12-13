// `NSString`, converted to and from Vertex strings.

package foundation

import { OnceLock } from "sync"
import { cStringBytes, cStrToString } from "io"
import { ObjcClass, Retained, Class, Sel, sendCStr1, sendCStrRet } from "darwin/objc"

@cfg(any(target_os = "macos", target_os = "ios"))
static CLS_NSSTRING: OnceLock<Class> = OnceLock.new()

@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_STRING_UTF8: OnceLock<Sel> = OnceLock.new()

@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_UTF8_STRING: OnceLock<Sel> = OnceLock.new()

public struct NSString

implement ObjcClass for NSString {
    func className() -> &static string { "NSString" }
}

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

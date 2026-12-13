// `NSURL`: file URLs, as file panels return them.

package foundation

import { OnceLock } from "sync"
import { ObjcClass, Retained, Class, Sel, send0, sendPtr1, sendBoolRet } from "darwin/objc"

@cfg(any(target_os = "macos", target_os = "ios"))
static CLS_NSURL: OnceLock<Class> = OnceLock.new()

@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_FILE_URL_PATH: OnceLock<Sel> = OnceLock.new()

@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_URL_PATH: OnceLock<Sel> = OnceLock.new()

public struct NSURL

implement ObjcClass for NSURL {
    func className() -> &static string { "NSURL" }
}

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

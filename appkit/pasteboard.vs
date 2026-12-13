// `NSPasteboard`: the general pasteboard (clipboard).

package appkit

import { OnceLock } from "sync"
import {
    ObjcClass, Retained, Class, Sel, send0, sendPtr1, sendBoolPtr2, sendIntRet,
} from "darwin/objc"
import { NSString } from "darwin/foundation"

@cfg(target_os = "macos")
static CLS_NSPASTEBOARD: OnceLock<Class> = OnceLock.new()

public struct NSPasteboard

implement ObjcClass for NSPasteboard {
    func className() -> &static string { "NSPasteboard" }
}

implement NSPasteboard {
    @cfg(target_os = "macos")
    public func general() -> Option<Retained<NSPasteboard>> {
        let cls = CLS_NSPASTEBOARD.getOrInit(func() -> Class { Class.getOrPanic("NSPasteboard") })
        let raw = unsafe { send0(cls.asRaw(), Sel.register("generalPasteboard")) }
        unsafe { Retained<NSPasteboard>.retain(raw) }
    }

    @cfg(target_os = "macos")
    public func clearContents(pb: &Retained<NSPasteboard>) {
        let _ = unsafe { sendIntRet(pb.asRaw(), Sel.register("clearContents")) }
    }

    @cfg(target_os = "macos")
    public func stringForType(pb: &Retained<NSPasteboard>, uti: &string) -> Option<string> {
        let pbType = NSString.fromStr(uti)
        let raw = unsafe { sendPtr1(pb.asRaw(), Sel.register("stringForType:"), pbType.asRaw()) }
        if raw.isNull() { None } else { Some(unsafe { NSString.rawToString(raw) }) }
    }

    @cfg(target_os = "macos")
    public func setStringForType(pb: &Retained<NSPasteboard>, text: &string, uti: &string) -> bool {
        let nsText = NSString.fromStr(text)
        let pbType = NSString.fromStr(uti)
        unsafe { sendBoolPtr2(pb.asRaw(), Sel.register("setString:forType:"), nsText.asRaw(), pbType.asRaw()) }
    }
}

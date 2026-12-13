// `MTLBuffer`: GPU memory the CPU can see.

package metal

import { OnceLock } from "sync"
import { ObjcClass, Retained, Sel, send0, sendUintRet } from "darwin/objc"

@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_LENGTH: OnceLock<Sel> = OnceLock.new()

@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_CONTENTS: OnceLock<Sel> = OnceLock.new()

public struct MTLBuffer

implement ObjcClass for MTLBuffer {
    func className() -> &static string { "MTLBuffer" }
}

implement MTLBuffer {
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func length(buf: &Retained<MTLBuffer>) -> uint64 {
        let sel = SEL_LENGTH.getOrInit(func() -> Sel { Sel.register("length") })
        unsafe { sendUintRet(buf.asRaw(), *sel) }
    }

    @cfg(any(target_os = "macos", target_os = "ios"))
    public func contents(buf: &Retained<MTLBuffer>) -> *mut c_void {
        let sel = SEL_CONTENTS.getOrInit(func() -> Sel { Sel.register("contents") })
        unsafe { send0(buf.asRaw(), *sel) }
    }
}

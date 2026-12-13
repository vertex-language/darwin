// `MTLDevice`: the GPU, and what it creates.

package metal

import { OnceLock } from "sync"
import { ObjcClass, Retained, Sel, send0, sendPtrUint2 } from "darwin/objc"
import { NSString } from "darwin/foundation"

@cfg(any(target_os = "macos", target_os = "ios"))
@link(name = "Metal", kind = "framework")
unsafe extern "C" {
    func MTLCreateSystemDefaultDevice() -> *mut c_void
}

@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_NAME: OnceLock<Sel> = OnceLock.new()

@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_NEW_CMD_QUEUE: OnceLock<Sel> = OnceLock.new()

@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_NEW_BUFFER_LEN: OnceLock<Sel> = OnceLock.new()

public struct MTLDevice

implement ObjcClass for MTLDevice {
    func className() -> &static string { "MTLDevice" }
}

implement MTLDevice {
    /// Returns the system's preferred Metal GPU device, or `None` if unavailable.
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func systemDefault() -> Option<Retained<MTLDevice>> {
        let raw = unsafe { MTLCreateSystemDefaultDevice() }
        unsafe { Retained<MTLDevice>.fromRaw(raw) }
    }

    @cfg(any(target_os = "macos", target_os = "ios"))
    public func name(dev: &Retained<MTLDevice>) -> string {
        let sel = SEL_NAME.getOrInit(func() -> Sel { Sel.register("name") })
        let raw = unsafe { send0(dev.asRaw(), *sel) }
        unsafe { NSString.rawToString(raw) }
    }

    @cfg(any(target_os = "macos", target_os = "ios"))
    public func newCommandQueue(dev: &Retained<MTLDevice>) -> Option<Retained<MTLCommandQueue>> {
        let sel = SEL_NEW_CMD_QUEUE.getOrInit(func() -> Sel { Sel.register("newCommandQueue") })
        let raw = unsafe { send0(dev.asRaw(), *sel) }
        unsafe { Retained<MTLCommandQueue>.fromRaw(raw) }
    }

    @cfg(any(target_os = "macos", target_os = "ios"))
    public func newBufferWithLength(
        dev: &Retained<MTLDevice>,
        length: uint64,
        options: uint64,
    ) -> Option<Retained<MTLBuffer>> {
        let sel = SEL_NEW_BUFFER_LEN.getOrInit(func() -> Sel { Sel.register("newBufferWithLength:options:") })
        let raw = unsafe { sendPtrUint2(dev.asRaw(), *sel, length, options) }
        unsafe { Retained<MTLBuffer>.fromRaw(raw) }
    }
}

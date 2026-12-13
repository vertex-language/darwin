// `MTLCommandQueue` and `MTLCommandBuffer`, and the `MTLDrawable` protocol a
// command buffer presents.

package metal

import { OnceLock } from "sync"
import {
    ObjcClass, Retained, Class, Sel, send0, sendVoid0, sendPtr1, sendVoidPtr1, sendVoidUint,
    sendPtrUint1,
} from "darwin/objc"

@cfg(any(target_os = "macos", target_os = "ios"))
unsafe extern "C" {
    @linkName("objc_msgSend")
    func cMsgSendClearColor(obj: *mut c_void, sel: *mut c_void, color: MTLClearColor)
}

@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_COMMAND_BUFFER: OnceLock<Sel> = OnceLock.new()

public struct MTLCommandQueue

implement ObjcClass for MTLCommandQueue {
    func className() -> &static string { "MTLCommandQueue" }
}

implement MTLCommandQueue {
    /// A new command buffer (autoreleased by Metal; retained here).
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func commandBuffer(queue: &Retained<MTLCommandQueue>) -> Option<Retained<MTLCommandBuffer>> {
        let sel = SEL_COMMAND_BUFFER.getOrInit(func() -> Sel { Sel.register("commandBuffer") })
        let raw = unsafe { send0(queue.asRaw(), *sel) }
        unsafe { Retained<MTLCommandBuffer>.retain(raw) }
    }
}

public struct MTLCommandBuffer

implement ObjcClass for MTLCommandBuffer {
    func className() -> &static string { "MTLCommandBuffer" }
}

implement MTLCommandBuffer {
    /// Encodes a render pass that only clears `drawable` to `color`.
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func clear<D: MTLDrawable>(buf: &Retained<MTLCommandBuffer>, drawable: &Retained<D>, color: MTLClearColor) {
        unsafe {
            let texture = send0(drawable.asRaw(), Sel.register("texture"))
            let descCls = Class.getOrPanic("MTLRenderPassDescriptor")
            let desc = send0(descCls.asRaw(), Sel.register("renderPassDescriptor"))
            let attachments = send0(desc, Sel.register("colorAttachments"))
            let att = sendPtrUint1(attachments, Sel.register("objectAtIndexedSubscript:"), 0)
            sendVoidPtr1(att, Sel.register("setTexture:"), texture)
            sendVoidUint(att, Sel.register("setLoadAction:"), 2)   // MTLLoadActionClear
            sendVoidUint(att, Sel.register("setStoreAction:"), 1)  // MTLStoreActionStore
            cMsgSendClearColor(att, Sel.register("setClearColor:").asRaw(), color)
            let encoder = sendPtr1(buf.asRaw(), Sel.register("renderCommandEncoderWithDescriptor:"), desc)
            sendVoid0(encoder, Sel.register("endEncoding"))
        }
    }

    /// Shows `drawable` once the buffer's work is done.
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func present<D: MTLDrawable>(buf: &Retained<MTLCommandBuffer>, drawable: &Retained<D>) {
        unsafe { sendVoidPtr1(buf.asRaw(), Sel.register("presentDrawable:"), drawable.asRaw()) }
    }

    /// Sends the buffer to the GPU.
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func commit(buf: &Retained<MTLCommandBuffer>) {
        unsafe { sendVoid0(buf.asRaw(), Sel.register("commit")) }
    }
}

/// Something a command buffer can present: Metal's `MTLDrawable` protocol.
/// `darwin/quartzcore`'s `CAMetalDrawable` is one.
public trait MTLDrawable: ObjcClass {}

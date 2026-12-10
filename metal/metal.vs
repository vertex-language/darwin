// Typed bindings for Apple's Metal framework (`objc/metal`) — foundation for `gpu`.

package metal

import { OnceLock } from "sync"
import {
    ObjcClass, Retained, Class, Sel,
    send0, sendVoid0, sendPtr1, sendVoidPtr1, sendVoidUint, sendPtrUint1, sendUintRet, sendPtrUint2,
} from "objc"
import { NSString } from "objc/foundation"

@cfg(any(target_os = "macos", target_os = "ios"))
@link(name = "Metal", kind = "framework")
unsafe extern "C" {
    func MTLCreateSystemDefaultDevice() -> *mut c_void
}

@cfg(any(target_os = "macos", target_os = "ios"))
unsafe extern "C" {
    @linkName("objc_msgSend")
    func cMsgSendClearColor(obj: *mut c_void, sel: *mut c_void, color: MTLClearColor)
}

/// `MTLPixelFormat` values.
public struct MTLPixelFormat

implement MTLPixelFormat {
    /// 8-bit blue, green, red, alpha: what a `CAMetalLayer` shows by default.
    public const BGRA8_UNORM: uint64 = 80
}

/// The color a render pass clears its target to (`MTLClearColor`).
@repr(C)
@derive(Clone, Copy, PartialEq, Debug)
public struct MTLClearColor {
    public red: float64
    public green: float64
    public blue: float64
    public alpha: float64
}

implement MTLClearColor {
    public func new(red: float64, green: float64, blue: float64, alpha: float64) -> MTLClearColor {
        MTLClearColor { red, green, blue, alpha }
    }
}

/// Metal resource storage mode flags (`MTLResourceOptions`).
public struct MTLResourceOptions

implement MTLResourceOptions {
    /// CPU + GPU shared memory (Apple Silicon unified memory).
    public const STORAGE_SHARED: uint64 = 0
    /// CPU + GPU synchronized managed memory (discrete macOS GPUs).
    public const STORAGE_MANAGED: uint64 = 1 << 4
    /// GPU-private memory.
    public const STORAGE_PRIVATE: uint64 = 2 << 4
}

// ---------------------------------------------------------------------------
// MTLCommandQueue
// ---------------------------------------------------------------------------

public struct MTLCommandQueue

implement ObjcClass for MTLCommandQueue {
    func className() -> &static string { "MTLCommandQueue" }
}

@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_COMMAND_BUFFER: OnceLock<Sel> = OnceLock.new()

implement MTLCommandQueue {
    /// A new command buffer (autoreleased by Metal; retained here).
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func commandBuffer(queue: &Retained<MTLCommandQueue>) -> Option<Retained<MTLCommandBuffer>> {
        let sel = SEL_COMMAND_BUFFER.getOrInit(func() -> Sel { Sel.register("commandBuffer") })
        let raw = unsafe { send0(queue.asRaw(), *sel) }
        unsafe { Retained<MTLCommandBuffer>.retain(raw) }
    }
}

// ---------------------------------------------------------------------------
// MTLCommandBuffer and CAMetalDrawable
// ---------------------------------------------------------------------------

public struct MTLCommandBuffer

implement ObjcClass for MTLCommandBuffer {
    func className() -> &static string { "MTLCommandBuffer" }
}

/// A `CAMetalLayer`'s drawable: one frame's texture, presented once drawn.
public struct CAMetalDrawable

implement ObjcClass for CAMetalDrawable {
    func className() -> &static string { "CAMetalDrawable" }
}

implement CAMetalDrawable {
    /// Points `layer` (a `CAMetalLayer`, such as the one `window/raw` hands
    /// out) at `device`, drawing BGRA8.
    ///
    /// Unsafe: `layer` must be a live `CAMetalLayer`.
    @cfg(any(target_os = "macos", target_os = "ios"))
    public unsafe func attachLayer(layer: *mut c_void, device: &Retained<MTLDevice>) {
        unsafe {
            sendVoidPtr1(layer, Sel.register("setDevice:"), device.asRaw())
            sendVoidUint(layer, Sel.register("setPixelFormat:"), MTLPixelFormat.BGRA8_UNORM)
        }
    }

    /// The layer's next drawable, waiting up to a second for one to free up.
    /// Call it inside an `AutoreleasePool` each frame.
    ///
    /// Unsafe: `layer` must be a live `CAMetalLayer` with a device.
    @cfg(any(target_os = "macos", target_os = "ios"))
    public unsafe func next(layer: *mut c_void) -> Option<Retained<CAMetalDrawable>> {
        let raw = unsafe { send0(layer, Sel.register("nextDrawable")) }
        unsafe { Retained<CAMetalDrawable>.retain(raw) }
    }
}

implement MTLCommandBuffer {
    /// Encodes a render pass that only clears `drawable` to `color`.
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func clear(buf: &Retained<MTLCommandBuffer>, drawable: &Retained<CAMetalDrawable>, color: MTLClearColor) {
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
    public func present(buf: &Retained<MTLCommandBuffer>, drawable: &Retained<CAMetalDrawable>) {
        unsafe { sendVoidPtr1(buf.asRaw(), Sel.register("presentDrawable:"), drawable.asRaw()) }
    }

    /// Sends the buffer to the GPU.
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func commit(buf: &Retained<MTLCommandBuffer>) {
        unsafe { sendVoid0(buf.asRaw(), Sel.register("commit")) }
    }
}

// ---------------------------------------------------------------------------
// MTLBuffer
// ---------------------------------------------------------------------------

public struct MTLBuffer

implement ObjcClass for MTLBuffer {
    func className() -> &static string { "MTLBuffer" }
}

@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_LENGTH: OnceLock<Sel> = OnceLock.new()
@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_CONTENTS: OnceLock<Sel> = OnceLock.new()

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

// ---------------------------------------------------------------------------
// MTLDevice
// ---------------------------------------------------------------------------

public struct MTLDevice

implement ObjcClass for MTLDevice {
    func className() -> &static string { "MTLDevice" }
}

@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_NAME: OnceLock<Sel> = OnceLock.new()
@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_NEW_CMD_QUEUE: OnceLock<Sel> = OnceLock.new()
@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_NEW_BUFFER_LEN: OnceLock<Sel> = OnceLock.new()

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

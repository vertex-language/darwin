// `CAMetalDrawable`: one frame of a `CAMetalLayer`.

package quartzcore

import { ObjcClass, Retained, Sel, send0, sendVoidPtr1, sendVoidUint } from "darwin/objc"
import { MTLDevice, MTLPixelFormat, MTLDrawable } from "darwin/metal"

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

implement MTLDrawable for CAMetalDrawable {}

// `CAMetalLayer`: a layer whose contents are Metal drawables.

package quartzcore

import { OnceLock } from "sync"
import {
    ObjcClass, Retained, Class, Sel, send0, sendVoidF64, sendF64Ret, sendVoidBool, sendBoolRet,
} from "darwin/objc"

@cfg(any(target_os = "macos", target_os = "ios"))
static CLS_CAMETALLAYER: OnceLock<Class> = OnceLock.new()

@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_LAYER: OnceLock<Sel> = OnceLock.new()

@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_SET_CONTENTS_SCALE: OnceLock<Sel> = OnceLock.new()

@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_CONTENTS_SCALE: OnceLock<Sel> = OnceLock.new()

@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_SET_OPAQUE: OnceLock<Sel> = OnceLock.new()

@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_IS_OPAQUE: OnceLock<Sel> = OnceLock.new()

/// `CAMetalLayer` — CoreAnimation layer backed by Metal drawables for `gpu`.
public struct CAMetalLayer

implement ObjcClass for CAMetalLayer {
    func className() -> &static string { "CAMetalLayer" }
}

implement CAMetalLayer {
    /// Allocates and returns a new `CAMetalLayer`.
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func new() -> Option<Retained<CAMetalLayer>> {
        let cls = CLS_CAMETALLAYER.getOrInit(func() -> Class { Class.getOrPanic("CAMetalLayer") })
        let sel = SEL_LAYER.getOrInit(func() -> Sel { Sel.register("layer") })
        let raw = unsafe { send0(cls.asRaw(), *sel) }
        unsafe { Retained<CAMetalLayer>.retain(raw) }
    }

    @cfg(any(target_os = "macos", target_os = "ios"))
    public func setContentsScale(layer: &Retained<CAMetalLayer>, scale: float64) {
        let sel = SEL_SET_CONTENTS_SCALE.getOrInit(func() -> Sel { Sel.register("setContentsScale:") })
        unsafe { sendVoidF64(layer.asRaw(), *sel, scale) }
    }

    @cfg(any(target_os = "macos", target_os = "ios"))
    public func contentsScale(layer: &Retained<CAMetalLayer>) -> float64 {
        let sel = SEL_CONTENTS_SCALE.getOrInit(func() -> Sel { Sel.register("contentsScale") })
        unsafe { sendF64Ret(layer.asRaw(), *sel) }
    }

    @cfg(any(target_os = "macos", target_os = "ios"))
    public func setOpaque(layer: &Retained<CAMetalLayer>, opaque: bool) {
        let sel = SEL_SET_OPAQUE.getOrInit(func() -> Sel { Sel.register("setOpaque:") })
        unsafe { sendVoidBool(layer.asRaw(), *sel, opaque) }
    }

    @cfg(any(target_os = "macos", target_os = "ios"))
    public func isOpaque(layer: &Retained<CAMetalLayer>) -> bool {
        let sel = SEL_IS_OPAQUE.getOrInit(func() -> Sel { Sel.register("isOpaque") })
        unsafe { sendBoolRet(layer.asRaw(), *sel) }
    }
}

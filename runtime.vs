// Safe, modern Objective-C runtime bridge for Vertex (`objc`).
// Inspired by Rust's `objc2`: RAII `Retained<T>`, `AutoreleasePool`,
// `OnceLock`-cached `Class`/`Sel`, `ClassBuilder`, direct `@linkName("objc_msgSend")`
// typed dispatch, and `thread.MainThread`.

package objc

import { nullMut } from "ptr"
import { Send, Sync } from "marker"
import { cStringBytes } from "io"
import { MainThread as ThreadMainThread } from "thread"

/// Re-export of `std/thread`'s zero-sized main-thread proof token.
public type MainThread = ThreadMainThread

@cfg(any(target_os = "macos", target_os = "ios"))
@link(name = "objc", kind = "dylib")
unsafe extern "C" {
    func objc_getClass(name: *const uint8) -> *mut c_void
    func sel_registerName(name: *const uint8) -> *mut c_void
    func objc_retain(obj: *mut c_void) -> *mut c_void
    func objc_release(obj: *mut c_void)
    func objc_autoreleasePoolPush() -> *mut c_void
    func objc_autoreleasePoolPop(pool: *mut c_void)
    func objc_allocateClassPair(superCls: *mut c_void, name: *const uint8, extraBytes: uint) -> *mut c_void
    func objc_registerClassPair(cls: *mut c_void)
    func class_addMethod(cls: *mut c_void, sel: *mut c_void, imp: *mut c_void, types: *const uint8) -> uint8

    // Direct typed `objc_msgSend` aliases (emit direct BL stubs, exact ARM64 ABI, zero transmute).
    @linkName("objc_msgSend")
    func cMsgSend0(obj: *mut c_void, sel: *mut c_void) -> *mut c_void
    @linkName("objc_msgSend")
    func cMsgSendVoid0(obj: *mut c_void, sel: *mut c_void)
    @linkName("objc_msgSend")
    func cMsgSendPtr1(obj: *mut c_void, sel: *mut c_void, a: *mut c_void) -> *mut c_void
    @linkName("objc_msgSend")
    func cMsgSendCStr1(obj: *mut c_void, sel: *mut c_void, a: *const uint8) -> *mut c_void
    @linkName("objc_msgSend")
    func cMsgSendCStrRet(obj: *mut c_void, sel: *mut c_void) -> *const uint8
    @linkName("objc_msgSend")
    func cMsgSendVoidPtr1(obj: *mut c_void, sel: *mut c_void, a: *mut c_void)
    @linkName("objc_msgSend")
    func cMsgSendBoolPtr2(obj: *mut c_void, sel: *mut c_void, a: *mut c_void, b: *mut c_void) -> uint8
    @linkName("objc_msgSend")
    func cMsgSendBoolRet(obj: *mut c_void, sel: *mut c_void) -> uint8
    @linkName("objc_msgSend")
    func cMsgSendVoidBool(obj: *mut c_void, sel: *mut c_void, b: uint8)
    @linkName("objc_msgSend")
    func cMsgSendIntRet(obj: *mut c_void, sel: *mut c_void) -> int64
    @linkName("objc_msgSend")
    func cMsgSendVoidInt(obj: *mut c_void, sel: *mut c_void, v: int64)
    @linkName("objc_msgSend")
    func cMsgSendUintRet(obj: *mut c_void, sel: *mut c_void) -> uint64
    @linkName("objc_msgSend")
    func cMsgSendUint16Ret(obj: *mut c_void, sel: *mut c_void) -> uint16
    @linkName("objc_msgSend")
    func cMsgSendVoidUint(obj: *mut c_void, sel: *mut c_void, v: uint64)
    @linkName("objc_msgSend")
    func cMsgSendPtrUint1(obj: *mut c_void, sel: *mut c_void, v: uint64) -> *mut c_void
    @linkName("objc_msgSend")
    func cMsgSendPtrUint2(obj: *mut c_void, sel: *mut c_void, a: uint64, b: uint64) -> *mut c_void
    @linkName("objc_msgSend")
    func cMsgSendF64Ret(obj: *mut c_void, sel: *mut c_void) -> float64
    @linkName("objc_msgSend")
    func cMsgSendVoidF64(obj: *mut c_void, sel: *mut c_void, v: float64)
    @linkName("objc_msgSend")
    func cMsgSendPtrF64(obj: *mut c_void, sel: *mut c_void, v: float64) -> *mut c_void
    @linkName("objc_msgSend")
    func cMsgSendSize(obj: *mut c_void, sel: *mut c_void, sz: CGSize)
    @linkName("objc_msgSend")
    func cMsgSendPointRet(obj: *mut c_void, sel: *mut c_void) -> CGPoint
    @linkName("objc_msgSend")
    func cMsgSendRectRet(obj: *mut c_void, sel: *mut c_void) -> CGRect
    @linkName("objc_msgSend")
    func cMsgSendVoidPtrInt(obj: *mut c_void, sel: *mut c_void, a: *mut c_void, v: int64)
    @linkName("objc_msgSend")
    func cMsgSendVoidPtr2(obj: *mut c_void, sel: *mut c_void, a: *mut c_void, b: *mut c_void)
    @linkName("objc_msgSend")
    func cMsgSendPtr2(obj: *mut c_void, sel: *mut c_void, a: *mut c_void, b: *mut c_void) -> *mut c_void
    @linkName("objc_msgSend")
    func cMsgSendPtr3(obj: *mut c_void, sel: *mut c_void, a: *mut c_void, b: *mut c_void, c: *mut c_void) -> *mut c_void
    @linkName("objc_msgSend")
    func cMsgSendBoolPtr1(obj: *mut c_void, sel: *mut c_void, a: *mut c_void) -> uint8
    @linkName("objc_msgSend")
    func cMsgSendF32Ret(obj: *mut c_void, sel: *mut c_void) -> float32
    @linkName("objc_msgSend")
    func cMsgSendVoidPoint(obj: *mut c_void, sel: *mut c_void, p: CGPoint)
    @linkName("objc_msgSend")
    func cMsgSendVoidRect(obj: *mut c_void, sel: *mut c_void, r: CGRect)
    @linkName("objc_msgSend")
    func cMsgSendPtrRect(obj: *mut c_void, sel: *mut c_void, r: CGRect) -> *mut c_void
    @linkName("objc_msgSend")
    func cMsgSendRectRect(obj: *mut c_void, sel: *mut c_void, r: CGRect) -> CGRect
    @linkName("objc_msgSend")
    func cMsgSendPointPointPtr(obj: *mut c_void, sel: *mut c_void, p: CGPoint, a: *mut c_void) -> CGPoint
    @linkName("objc_msgSend")
    func cMsgSendVoidPtrPtrBoolPtr(obj: *mut c_void, sel: *mut c_void, a: *mut c_void, b: *mut c_void, c: uint8, d: *mut c_void)
    @linkName("objc_msgSend")
    func cMsgSendPtrRectUintPtrPtr(obj: *mut c_void, sel: *mut c_void, r: CGRect, v: uint64, a: *mut c_void, b: *mut c_void) -> *mut c_void
}

/// Marker trait implemented by every typed Objective-C class wrapper.
public trait ObjcClass {
    /// Objective-C class name registered with the runtime (e.g. `"NSWindow"`).
    func className() -> &static string
}

/// An Objective-C class handle (`Class`). Safe to cache in a static `OnceLock<Class>`.
@derive(Clone, Copy, PartialEq, Eq, Debug)
public struct Class {
    raw: *mut c_void
}

unsafe implement Send for Class {}
unsafe implement Sync for Class {}

implement Class {
    /// Looks up a registered Objective-C class by name.
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func get(name: &string) -> Option<Class> {
        let c = cStringBytes(name)
        let raw = unsafe { objc_getClass(c.asPtr()) }
        if raw.isNull() { None } else { Some(Class { raw }) }
    }

    @cfg(not(any(target_os = "macos", target_os = "ios")))
    public func get(_name: &string) -> Option<Class> { None }

    /// Looks up a class by name, panicking if the framework is not linked.
    public func getOrPanic(name: &string) -> Class {
        match Class.get(name) {
            Some(c) => c
            None => panic("Objective-C class `{name}` not found")
        }
    }

    public func asRaw(&self) -> *mut c_void { self.raw }
}

/// An Objective-C selector (`SEL`). Safe to cache in a static `OnceLock<Sel>`.
@derive(Clone, Copy, PartialEq, Eq, Debug)
public struct Sel {
    raw: *mut c_void
}

unsafe implement Send for Sel {}
unsafe implement Sync for Sel {}

implement Sel {
    /// Registers or retrieves the Objective-C selector for `name` (e.g. `"setTitle:"`).
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func register(name: &string) -> Sel {
        let c = cStringBytes(name)
        Sel { raw: unsafe { sel_registerName(c.asPtr()) } }
    }

    @cfg(not(any(target_os = "macos", target_os = "ios")))
    public func register(_name: &string) -> Sel {
        Sel { raw: nullMut<c_void>() }
    }

    public func asRaw(&self) -> *mut c_void { self.raw }
}

/// Builder for defining a new Objective-C subclass at runtime (`objc2::define_class!`).
public struct ClassBuilder {
    cls: *mut c_void
}

implement ClassBuilder {
    /// Allocates a new subclass named `name` inheriting from `superClass`.
    /// Returns `None` if a class with `name` already exists.
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func new(name: &string, superClass: Class) -> Option<ClassBuilder> {
        let c = cStringBytes(name)
        let cls = unsafe { objc_allocateClassPair(superClass.raw, c.asPtr(), 0) }
        if cls.isNull() { None } else { Some(ClassBuilder { cls }) }
    }

    @cfg(not(any(target_os = "macos", target_os = "ios")))
    public func new(_name: &string, _superClass: Class) -> Option<ClassBuilder> { None }

    /// Adds an Objective-C method implementation (`imp`) with type encoding `types`
    /// (for example `"v@:@"` for `void f(id, SEL, id)`).
    @cfg(any(target_os = "macos", target_os = "ios"))
    public unsafe func addMethod(&mut self, sel: Sel, imp: *mut c_void, types: &string) -> bool {
        let c = cStringBytes(types)
        unsafe { class_addMethod(self.cls, sel.raw, imp, c.asPtr()) != 0 }
    }

    @cfg(not(any(target_os = "macos", target_os = "ios")))
    public unsafe func addMethod(&mut self, _sel: Sel, _imp: *mut c_void, _types: &string) -> bool {
        false
    }

    /// Finalizes and registers the subclass with the Objective-C runtime.
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func register(self) -> Class {
        unsafe { objc_registerClassPair(self.cls) }
        Class { raw: self.cls }
    }

    @cfg(not(any(target_os = "macos", target_os = "ios")))
    public func register(self) -> Class {
        Class { raw: self.cls }
    }
}

// ---------------------------------------------------------------------------
// Direct typed `objc_msgSend` dispatch helpers
// ---------------------------------------------------------------------------

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func send0(obj: *mut c_void, sel: Sel) -> *mut c_void {
    unsafe { cMsgSend0(obj, sel.raw) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendVoid0(obj: *mut c_void, sel: Sel) {
    unsafe { cMsgSendVoid0(obj, sel.raw) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendPtr1(obj: *mut c_void, sel: Sel, a: *mut c_void) -> *mut c_void {
    unsafe { cMsgSendPtr1(obj, sel.raw, a) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendCStr1(obj: *mut c_void, sel: Sel, a: *const uint8) -> *mut c_void {
    unsafe { cMsgSendCStr1(obj, sel.raw, a) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendCStrRet(obj: *mut c_void, sel: Sel) -> *const uint8 {
    unsafe { cMsgSendCStrRet(obj, sel.raw) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendVoidPtr1(obj: *mut c_void, sel: Sel, a: *mut c_void) {
    unsafe { cMsgSendVoidPtr1(obj, sel.raw, a) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendBoolPtr2(obj: *mut c_void, sel: Sel, a: *mut c_void, b: *mut c_void) -> bool {
    unsafe { cMsgSendBoolPtr2(obj, sel.raw, a, b) != 0 }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendBoolRet(obj: *mut c_void, sel: Sel) -> bool {
    unsafe { cMsgSendBoolRet(obj, sel.raw) != 0 }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendVoidBool(obj: *mut c_void, sel: Sel, b: bool) {
    let v: uint8 = if b { 1 } else { 0 }
    unsafe { cMsgSendVoidBool(obj, sel.raw, v) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendIntRet(obj: *mut c_void, sel: Sel) -> int64 {
    unsafe { cMsgSendIntRet(obj, sel.raw) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendVoidInt(obj: *mut c_void, sel: Sel, v: int64) {
    unsafe { cMsgSendVoidInt(obj, sel.raw, v) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendUintRet(obj: *mut c_void, sel: Sel) -> uint64 {
    unsafe { cMsgSendUintRet(obj, sel.raw) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendUint16Ret(obj: *mut c_void, sel: Sel) -> uint16 {
    unsafe { cMsgSendUint16Ret(obj, sel.raw) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendVoidUint(obj: *mut c_void, sel: Sel, v: uint64) {
    unsafe { cMsgSendVoidUint(obj, sel.raw, v) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendPtrUint1(obj: *mut c_void, sel: Sel, v: uint64) -> *mut c_void {
    unsafe { cMsgSendPtrUint1(obj, sel.raw, v) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendPtrUint2(obj: *mut c_void, sel: Sel, a: uint64, b: uint64) -> *mut c_void {
    unsafe { cMsgSendPtrUint2(obj, sel.raw, a, b) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendF64Ret(obj: *mut c_void, sel: Sel) -> float64 {
    unsafe { cMsgSendF64Ret(obj, sel.raw) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendVoidF64(obj: *mut c_void, sel: Sel, v: float64) {
    unsafe { cMsgSendVoidF64(obj, sel.raw, v) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendPtrF64(obj: *mut c_void, sel: Sel, v: float64) -> *mut c_void {
    unsafe { cMsgSendPtrF64(obj, sel.raw, v) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendSize(obj: *mut c_void, sel: Sel, sz: CGSize) {
    unsafe { cMsgSendSize(obj, sel.raw, sz) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendPointRet(obj: *mut c_void, sel: Sel) -> CGPoint {
    unsafe { cMsgSendPointRet(obj, sel.raw) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendRectRet(obj: *mut c_void, sel: Sel) -> CGRect {
    unsafe { cMsgSendRectRet(obj, sel.raw) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendVoidPtr2(obj: *mut c_void, sel: Sel, a: *mut c_void, b: *mut c_void) {
    unsafe { cMsgSendVoidPtr2(obj, sel.raw, a, b) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendPtr2(obj: *mut c_void, sel: Sel, a: *mut c_void, b: *mut c_void) -> *mut c_void {
    unsafe { cMsgSendPtr2(obj, sel.raw, a, b) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendPtr3(obj: *mut c_void, sel: Sel, a: *mut c_void, b: *mut c_void, c: *mut c_void) -> *mut c_void {
    unsafe { cMsgSendPtr3(obj, sel.raw, a, b, c) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendBoolPtr1(obj: *mut c_void, sel: Sel, a: *mut c_void) -> bool {
    unsafe { cMsgSendBoolPtr1(obj, sel.raw, a) != 0 }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendF32Ret(obj: *mut c_void, sel: Sel) -> float32 {
    unsafe { cMsgSendF32Ret(obj, sel.raw) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendVoidPoint(obj: *mut c_void, sel: Sel, p: CGPoint) {
    unsafe { cMsgSendVoidPoint(obj, sel.raw, p) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendVoidRect(obj: *mut c_void, sel: Sel, r: CGRect) {
    unsafe { cMsgSendVoidRect(obj, sel.raw, r) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendPtrRect(obj: *mut c_void, sel: Sel, r: CGRect) -> *mut c_void {
    unsafe { cMsgSendPtrRect(obj, sel.raw, r) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendRectRect(obj: *mut c_void, sel: Sel, r: CGRect) -> CGRect {
    unsafe { cMsgSendRectRect(obj, sel.raw, r) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendPointPointPtr(obj: *mut c_void, sel: Sel, p: CGPoint, a: *mut c_void) -> CGPoint {
    unsafe { cMsgSendPointPointPtr(obj, sel.raw, p, a) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendVoidPtrPtrBoolPtr(obj: *mut c_void, sel: Sel, a: *mut c_void, b: *mut c_void, c: bool, d: *mut c_void) {
    let v: uint8 = if c { 1 } else { 0 }
    unsafe { cMsgSendVoidPtrPtrBoolPtr(obj, sel.raw, a, b, v, d) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendPtrRectUintPtrPtr(obj: *mut c_void, sel: Sel, r: CGRect, v: uint64, a: *mut c_void, b: *mut c_void) -> *mut c_void {
    unsafe { cMsgSendPtrRectUintPtrPtr(obj, sel.raw, r, v, a, b) }
}

/// Returns true if `obj` responds to `sel` (`respondsToSelector:`).
@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func respondsTo(obj: *mut c_void, sel: Sel) -> bool {
    if obj.isNull() {
        return false
    }
    unsafe { cMsgSendBoolPtr1(obj, Sel.register("respondsToSelector:").raw, sel.raw) != 0 }
}

/// `[[cls alloc] init]`, returned +1.
@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func allocInit(cls: Class) -> *mut c_void {
    let allocated = unsafe { cMsgSend0(cls.raw, Sel.register("alloc").raw) }
    if allocated.isNull() {
        return allocated
    }
    unsafe { cMsgSend0(allocated, Sel.register("init").raw) }
}

@cfg(any(target_os = "macos", target_os = "ios"))
public unsafe func sendVoidPtrInt(obj: *mut c_void, sel: Sel, a: *mut c_void, v: int64) {
    unsafe { cMsgSendVoidPtrInt(obj, sel.raw, a, v) }
}

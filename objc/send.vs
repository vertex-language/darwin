// Typed `objc_msgSend` calls. Each signature is its own `@linkName` alias of
// `objc_msgSend`, so arguments and results go in the registers the ABI puts
// them in: no variadic call, no transmute.

package objc

import { CGPoint, CGRect, CGSize } from "darwin/coregraphics"

@cfg(any(target_os = "macos", target_os = "ios"))
@link(name = "objc", kind = "dylib")
unsafe extern "C" {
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

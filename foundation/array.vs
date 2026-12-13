// `NSArray`, read into and built from Vertex values.

package foundation

import { OnceLock } from "sync"
import {
    ObjcClass, Retained, Class, Sel, send0, sendUintRet, sendPtrUint1, sendVoidPtr1,
} from "darwin/objc"

@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_COUNT: OnceLock<Sel> = OnceLock.new()

@cfg(any(target_os = "macos", target_os = "ios"))
static SEL_OBJECT_AT: OnceLock<Sel> = OnceLock.new()

public struct NSArray

implement ObjcClass for NSArray {
    func className() -> &static string { "NSArray" }
}

implement NSArray {
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func count(arr: &Retained<NSArray>) -> uint64 {
        let sel = SEL_COUNT.getOrInit(func() -> Sel { Sel.register("count") })
        unsafe { sendUintRet(arr.asRaw(), *sel) }
    }

    @cfg(any(target_os = "macos", target_os = "ios"))
    public func objectAtIndexRaw(arr: &Retained<NSArray>, index: uint64) -> *mut c_void {
        let sel = SEL_OBJECT_AT.getOrInit(func() -> Sel { Sel.register("objectAtIndex:") })
        unsafe { sendPtrUint1(arr.asRaw(), *sel, index) }
    }

    /// Builds an `NSArray` of the given objects (each retained by the array).
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func fromRaws(objects: &[*mut c_void]) -> Retained<NSArray> {
        let cls = Class.getOrPanic("NSMutableArray")
        let raw = unsafe { send0(cls.asRaw(), Sel.register("array")) }
        let add = Sel.register("addObject:")
        var i: uint = 0
        while i < objects.len() {
            unsafe { sendVoidPtr1(raw, add, objects[i]) }
            i += 1
        }
        unsafe { Retained<NSArray>.retain(raw).unwrap() }
    }

    /// Builds an `NSArray` of `NSString`s.
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func fromStrings(items: &[string]) -> Retained<NSArray> {
        var keep: Vec<Retained<NSString>> = Vec.withCapacity(items.len())
        var raws: Vec<*mut c_void> = Vec.withCapacity(items.len())
        var i: uint = 0
        while i < items.len() {
            let ns = NSString.fromStr(items[i].asStr())
            raws.push(ns.asRaw())
            keep.push(ns)
            i += 1
        }
        NSArray.fromRaws(raws.asSlice())
    }
}

// `Class`, `Sel` and the `ObjcClass` trait that types a `Retained<T>`.

package objc

import { nullMut } from "ptr"
import { Send, Sync } from "marker"
import { cStringBytes } from "io"

@cfg(any(target_os = "macos", target_os = "ios"))
@link(name = "objc", kind = "dylib")
unsafe extern "C" {
    func objc_getClass(name: *const uint8) -> *mut c_void
    func sel_registerName(name: *const uint8) -> *mut c_void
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

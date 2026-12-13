// `ClassBuilder`: Objective-C subclasses defined at runtime, for delegates
// and views that call back into Vertex.

package objc

import { cStringBytes } from "io"

@cfg(any(target_os = "macos", target_os = "ios"))
@link(name = "objc", kind = "dylib")
unsafe extern "C" {
    func objc_allocateClassPair(superCls: *mut c_void, name: *const uint8, extraBytes: uint) -> *mut c_void
    func objc_registerClassPair(cls: *mut c_void)
    func class_addMethod(cls: *mut c_void, sel: *mut c_void, imp: *mut c_void, types: *const uint8) -> uint8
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

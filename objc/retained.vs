// RAII Objective-C smart pointer (`Retained<T>`), mirroring `objc2::rc::Retained`.

package objc

import { Drop } from "ops"
import { Clone } from "clone"
import { PartialEq, Eq } from "cmp"
import { Debug, Formatter, Error as FmtError } from "fmt"
import { PhantomData } from "marker"

/// Owned, reference-counted pointer to an Objective-C object of class `T`.
///
/// Calls `objc_retain` on `Clone` and `objc_release` on `Drop`.
/// Intentionally not `Send`/`Sync` by default because UIKit/AppKit objects are
/// main-thread-affine.
public struct Retained<T: ObjcClass> {
    raw: *mut c_void
    _marker: PhantomData<*mut T>
}

implement<T: ObjcClass> Retained<T> {
    /// Takes ownership of a `+1` retained Objective-C object (e.g. from `alloc`/`init` or `new`).
    /// Returns `None` if `raw` is null.
    public unsafe func fromRaw(raw: *mut c_void) -> Option<Retained<T>> {
        if raw.isNull() {
            None
        } else {
            Some(Retained { raw, _marker: PhantomData })
        }
    }

    /// Retains an unowned / autoreleased `+0` Objective-C object and returns an owned `Retained<T>`.
    /// Returns `None` if `raw` is null.
    @cfg(any(target_os = "macos", target_os = "ios"))
    public unsafe func retain(raw: *mut c_void) -> Option<Retained<T>> {
        if raw.isNull() {
            None
        } else {
            let r = unsafe { objc_retain(raw) }
            Some(Retained { raw: r, _marker: PhantomData })
        }
    }

    @cfg(not(any(target_os = "macos", target_os = "ios")))
    public unsafe func retain(_raw: *mut c_void) -> Option<Retained<T>> {
        None
    }

    /// Returns the underlying Objective-C object pointer (`id`).
    public func asRaw(&self) -> *mut c_void { self.raw }
}

implement<T: ObjcClass> Clone for Retained<T> {
    @cfg(any(target_os = "macos", target_os = "ios"))
    func clone(&self) -> Retained<T> {
        let r = unsafe { objc_retain(self.raw) }
        Retained { raw: r, _marker: PhantomData }
    }

    @cfg(not(any(target_os = "macos", target_os = "ios")))
    func clone(&self) -> Retained<T> {
        Retained { raw: self.raw, _marker: PhantomData }
    }
}

implement<T: ObjcClass> Drop for Retained<T> {
    @cfg(any(target_os = "macos", target_os = "ios"))
    func drop(&mut self) {
        if !self.raw.isNull() {
            unsafe { objc_release(self.raw) }
        }
    }

    @cfg(not(any(target_os = "macos", target_os = "ios")))
    func drop(&mut self) {}
}

implement<T: ObjcClass> PartialEq for Retained<T> {
    func eq(&self, other: &Retained<T>) -> bool {
        self.raw == other.raw
    }
}

implement<T: ObjcClass> Eq for Retained<T> {}

implement<T: ObjcClass> Debug for Retained<T> {
    func fmt(&self, f: &mut Formatter) raises FmtError {
        write(f, "Retained<{}>({:?})", T.className(), self.raw)?
    }
}

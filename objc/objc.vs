// The Objective-C runtime (`darwin/objc`): classes, selectors, retained
// objects, autorelease pools, blocks, and typed `objc_msgSend` calls.
//
// Every framework package (`darwin/foundation`, `darwin/appkit`, ...) is
// built on it. Modeled after Rust's `objc2`.

package objc

import { MainThread as ThreadMainThread } from "thread"

@cfg(any(target_os = "macos", target_os = "ios"))
@link(name = "objc", kind = "dylib")
unsafe extern "C" {
    func objc_retain(obj: *mut c_void) -> *mut c_void
    func objc_release(obj: *mut c_void)
    func objc_autoreleasePoolPush() -> *mut c_void
    func objc_autoreleasePoolPop(pool: *mut c_void)
}

/// Re-export of `std/thread`'s zero-sized main-thread proof token.
public type MainThread = ThreadMainThread

// RAII Objective-C autorelease pool (`AutoreleasePool`).

package objc

import { Drop } from "ops"
import { nullMut } from "ptr"

/// RAII Objective-C autorelease pool.
///
/// Pushes a pool on construction and pops it automatically when dropped, even
/// across `?` early returns.
public struct AutoreleasePool {
    token: *mut c_void
}

implement AutoreleasePool {
    @cfg(any(target_os = "macos", target_os = "ios"))
    public func new() -> AutoreleasePool {
        AutoreleasePool { token: unsafe { objc_autoreleasePoolPush() } }
    }

    @cfg(not(any(target_os = "macos", target_os = "ios")))
    public func new() -> AutoreleasePool {
        AutoreleasePool { token: nullMut<c_void>() }
    }
}

implement Drop for AutoreleasePool {
    @cfg(any(target_os = "macos", target_os = "ios"))
    func drop(&mut self) {
        if !self.token.isNull() {
            unsafe { objc_autoreleasePoolPop(self.token) }
        }
    }

    @cfg(not(any(target_os = "macos", target_os = "ios")))
    func drop(&mut self) {}
}

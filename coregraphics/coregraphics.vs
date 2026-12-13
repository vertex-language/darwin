// Apple's CoreGraphics framework (`darwin/coregraphics`): geometry types and
// display services. C functions keep Apple's names without the `CG` prefix
// (`CGWarpMouseCursorPosition` is `warpMouseCursorPosition`).

package coregraphics

@cfg(target_os = "macos")
@link(name = "CoreGraphics", kind = "framework")
unsafe extern "C" {
    func CGWarpMouseCursorPosition(point: CGPoint) -> int32
    func CGAssociateMouseAndMouseCursorPosition(connected: uint8) -> int32
}

/// Moves the cursor to `point`, in global display coordinates (origin at
/// the top-left of the main display), without posting a mouse event.
/// True on success.
@cfg(target_os = "macos")
public func warpMouseCursorPosition(point: CGPoint) -> bool {
    let err = unsafe { CGWarpMouseCursorPosition(point) }
    err == 0
}

/// Connects or disconnects the cursor from the mouse: disconnected, the
/// mouse still sends deltas but the cursor stays put. True on success.
@cfg(target_os = "macos")
public func associateMouseAndMouseCursorPosition(connected: bool) -> bool {
    let err = unsafe { CGAssociateMouseAndMouseCursorPosition(if connected { 1 } else { 0 }) }
    err == 0
}

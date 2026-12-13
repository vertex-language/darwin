// Metal value types: `MTLPixelFormat`, `MTLClearColor`, `MTLResourceOptions`.

package metal

/// `MTLPixelFormat` values.
public struct MTLPixelFormat

implement MTLPixelFormat {
    /// 8-bit blue, green, red, alpha: what a `CAMetalLayer` shows by default.
    public const BGRA8_UNORM: uint64 = 80
}

/// The color a render pass clears its target to (`MTLClearColor`).
@repr(C)
@derive(Clone, Copy, PartialEq, Debug)
public struct MTLClearColor {
    public red: float64
    public green: float64
    public blue: float64
    public alpha: float64
}

implement MTLClearColor {
    public func new(red: float64, green: float64, blue: float64, alpha: float64) -> MTLClearColor {
        MTLClearColor { red, green, blue, alpha }
    }
}

/// Metal resource storage mode flags (`MTLResourceOptions`).
public struct MTLResourceOptions

implement MTLResourceOptions {
    /// CPU + GPU shared memory (Apple Silicon unified memory).
    public const STORAGE_SHARED: uint64 = 0
    /// CPU + GPU synchronized managed memory (discrete macOS GPUs).
    public const STORAGE_MANAGED: uint64 = 1 << 4
    /// GPU-private memory.
    public const STORAGE_PRIVATE: uint64 = 2 << 4
}

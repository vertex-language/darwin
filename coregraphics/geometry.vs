// CoreGraphics geometry: `CGPoint`, `CGSize` and `CGRect`, laid out as C
// lays them out (`@repr(C)`), so they pass by value through `objc_msgSend`.

package coregraphics

/// A 2D point in CoreGraphics / AppKit coordinates.
@repr(C)
@derive(Clone, Copy, PartialEq, Debug)
public struct CGPoint {
    public x: float64
    public y: float64
}

implement CGPoint {
    public func new(x: float64, y: float64) -> CGPoint {
        CGPoint { x, y }
    }

    public func zero() -> CGPoint {
        CGPoint { x: 0.0, y: 0.0 }
    }
}

/// A 2D size in CoreGraphics / AppKit coordinates.
@repr(C)
@derive(Clone, Copy, PartialEq, Debug)
public struct CGSize {
    public width: float64
    public height: float64
}

implement CGSize {
    public func new(width: float64, height: float64) -> CGSize {
        CGSize { width, height }
    }

    public func zero() -> CGSize {
        CGSize { width: 0.0, height: 0.0 }
    }
}

/// A 2D rectangle in CoreGraphics / AppKit coordinates (ARM64 4-f64 HFA).
@repr(C)
@derive(Clone, Copy, PartialEq, Debug)
public struct CGRect {
    public origin: CGPoint
    public size: CGSize
}

implement CGRect {
    public func new(x: float64, y: float64, width: float64, height: float64) -> CGRect {
        CGRect {
            origin: CGPoint { x, y },
            size: CGSize { width, height },
        }
    }

    public func zero() -> CGRect {
        CGRect.new(0.0, 0.0, 0.0, 0.0)
    }
}

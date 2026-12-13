# objc

Official Objective-C runtime bridge and Apple framework bindings for [Vertex](https://github.com/vertex-language/vertex), modeled after Rust's `objc2` ecosystem.

- **Zero C wrapper libraries** — links Apple system frameworks directly via `@link(name = "...", kind = "framework")` and dispatches with exact non-variadic `objc_msgSend` ABI.
- **RAII memory safety** — `Retained<T>` (`objc_retain` on `Clone`, `objc_release` on `Drop`) and `AutoreleasePool` (drained automatically on `Drop`).
- **Compile-time main-thread safety** — AppKit/UIKit constructors require `MainThread` (re-exported from `std/thread`), preventing off-main-thread UI crashes.
- **Zero-allocation hot paths** — `Class` and `Sel` lookups are cached once in static `sync.OnceLock`s.
- **One repo, clean subpackages** — `objc` core runtime + `objc/foundation`, `objc/appkit`, `objc/quartzcore`, and `objc/metal` (foundation for `window`, `gpu`, and `ui`).

---

## Installation

Install Vertex, if you haven't yet:

```bash
curl -fsSL https://vertex-language.github.io/install.sh | sh
```

On Windows, run it in [WSL](https://learn.microsoft.com/windows/wsl/install) for now: Vertex can't link programs on Windows yet.

Then add `objc` to your module:

```bash
vertex add objc --git https://github.com/vertex-language/objc
```

---

## Packages

| Import | Contents |
| --- | --- |
| `"objc"` | `Retained<T>`, `AutoreleasePool`, `MainThread`, `ObjcClass`, `Class`, `Sel`, `ClassBuilder`, `CGPoint`, `CGSize`, `CGRect`, typed `send*` helpers |
| `"objc/foundation"` | `NSString`, `NSDate`, `NSURL`, `NSArray` |
| `"objc/appkit"` | `NSApplication`, `NSWindow`, `NSView`, `NSEvent`, `NSScreen`, `NSCursor`, `NSPasteboard`, `NSFilePanel`, `NSAlert` |
| `"objc/quartzcore"` | `CAMetalLayer` |
| `"objc/metal"` | `MTLDevice`, `MTLCommandQueue`, `MTLBuffer`, `MTLResourceOptions` |

---

## Example

```vertex
import { AutoreleasePool, MainThread, CGRect } from "objc"
import { NSApplication, NSWindow, NSView, NS_WINDOW_STYLE_TITLED, NS_WINDOW_STYLE_CLOSABLE } from "objc/appkit"
import { CAMetalLayer } from "objc/quartzcore"
import { MTLDevice, MTLResourceOptions } from "objc/metal"

func main() {
    let _pool = AutoreleasePool.new()
    let mtm = MainThread.current().unwrap()
    let _app = NSApplication.shared(mtm).unwrap()

    let win = NSWindow.new(mtm, CGRect.new(100.0, 100.0, 800.0, 600.0), NS_WINDOW_STYLE_TITLED | NS_WINDOW_STYLE_CLOSABLE).unwrap()
    win.setTitle("Vertex + objc")

    let view = NSWindow.contentView(&win).unwrap()
    let layer = CAMetalLayer.new().unwrap()
    NSView.setWantsLayer(&view, true)
    NSView.setMetalLayer(&view, &layer)

    if let Some(dev) = MTLDevice.systemDefault() {
        let buf = MTLDevice.newBufferWithLength(&dev, 4096, MTLResourceOptions.STORAGE_SHARED).unwrap()
        println("GPU: {} (buf={} bytes)", MTLDevice.name(&dev), MTLBuffer.length(&buf))
    }
}
```

---

## Testing

```bash
vertex test
```

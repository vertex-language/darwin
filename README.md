# darwin

Apple platform bindings for [Vertex](https://github.com/vertex-language/vertex), providing direct Objective-C runtime and framework bindings with typed message sends, `Retained<T>` memory management, and `MainThread` safety.

## Installation

Install [Vertex](https://github.com/vertex-language/vertex) if you haven't yet:

```bash
# Linux and macOS
curl -fsSL https://vertex-language.github.io/install.sh | sh
```

```powershell
# Windows (PowerShell)
irm https://vertex-language.github.io/install.ps1 | iex
```

Then add `darwin` to your module:

```bash
vertex add darwin
```

## Usage

```vertex
import { AutoreleasePool, MainThread } from "darwin/objc"
import { CGRect } from "darwin/coregraphics"
import { NSApplication, NSWindow, NSView, NS_WINDOW_STYLE_TITLED, NS_WINDOW_STYLE_CLOSABLE } from "darwin/appkit"
import { CAMetalLayer } from "darwin/quartzcore"
import { MTLDevice, MTLBuffer, MTLResourceOptions } from "darwin/metal"

func main() {
    let _pool = AutoreleasePool.new()
    let mtm = MainThread.current().unwrap()
    let _app = NSApplication.shared(mtm).unwrap()

    let win = NSWindow.new(
        mtm,
        CGRect.new(100.0, 100.0, 800.0, 600.0),
        NS_WINDOW_STYLE_TITLED | NS_WINDOW_STYLE_CLOSABLE,
    ).unwrap()
    NSWindow.setTitle(&win, "Vertex + darwin")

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

Or add `darwin` manually in `vs.mod`:

```pkl
deps {
    darwin = "*"
}
```

For cross-platform modules, scope `darwin` to macOS in `vs.mod`:

```pkl
target {
    macos {
        deps { darwin = "*" }
    }
}
```

## Packages

| Import | Framework | Contents |
| --- | --- | --- |
| `darwin/objc` | Objective-C runtime | `Retained<T>`, `AutoreleasePool`, `MainThread`, `ObjcClass`, `Class`, `Sel`, `ClassBuilder`, `Block`, typed `send*` calls |
| `darwin/coregraphics` | CoreGraphics | `CGPoint`, `CGSize`, `CGRect`, `warpMouseCursorPosition`, `associateMouseAndMouseCursorPosition` |
| `darwin/foundation` | Foundation | `NSString`, `NSDate`, `NSURL`, `NSArray`, `NSRunLoop` |
| `darwin/appkit` | AppKit | `NSApplication`, `NSWindow`, `NSView`, `NSEvent`, `NSScreen`, `NSCursor`, `NSPasteboard`, `NSFilePanel`, `NSAlert`, `NSMenu`, `NSMenuItem` |
| `darwin/quartzcore` | QuartzCore | `CAMetalLayer`, `CAMetalDrawable`, `CADisplayLink` |
| `darwin/metal` | Metal | `MTLDevice`, `MTLCommandQueue`, `MTLCommandBuffer`, `MTLBuffer`, `MTLDrawable`, `MTLPixelFormat`, `MTLClearColor`, `MTLResourceOptions` |

## Testing

```bash
vertex test
```

# darwin

Apple platform bindings for [Vertex](https://github.com/vertex-language/vertex): the Objective-C runtime and Apple's frameworks, one package per framework, modeled after Rust's `objc2` ecosystem.

- **No C wrapper libraries.** Frameworks link directly (`@link(name = "AppKit", kind = "framework")`), and every message send is a typed `@linkName("objc_msgSend")` alias with the exact ABI, not a variadic call.
- **Memory managed for you.** `Retained<T>` retains on `Clone` and releases on `Drop`; `AutoreleasePool` drains on `Drop`.
- **Main-thread safety in the types.** AppKit constructors take a `MainThread` token (from `std/thread`), so UI objects can't be created off the main thread.
- **No lookups on hot paths.** Classes and selectors are cached once in `OnceLock`s.

## Installation

Install Vertex, if you haven't yet:

```bash
curl -fsSL https://vertex-language.github.io/install.sh | sh
```

Then add `darwin` to your module:

```bash
vertex add darwin --git https://github.com/vertex-language/darwin
```

## Packages

| Import | Framework | Contents |
| --- | --- | --- |
| `"darwin/objc"` | Objective-C runtime | `Retained<T>`, `AutoreleasePool`, `MainThread`, `ObjcClass`, `Class`, `Sel`, `ClassBuilder`, `Block`, typed `send*` calls |
| `"darwin/coregraphics"` | CoreGraphics | `CGPoint`, `CGSize`, `CGRect`, `warpMouseCursorPosition`, `associateMouseAndMouseCursorPosition` |
| `"darwin/foundation"` | Foundation | `NSString`, `NSDate`, `NSURL`, `NSArray`, `NSRunLoop` |
| `"darwin/appkit"` | AppKit | `NSApplication`, `NSWindow`, `NSView`, `NSEvent`, `NSScreen`, `NSCursor`, `NSPasteboard`, `NSFilePanel`, `NSAlert`, `NSMenu`, `NSMenuItem` |
| `"darwin/quartzcore"` | QuartzCore | `CAMetalLayer`, `CAMetalDrawable`, `CADisplayLink` |
| `"darwin/metal"` | Metal | `MTLDevice`, `MTLCommandQueue`, `MTLCommandBuffer`, `MTLBuffer`, `MTLDrawable`, `MTLPixelFormat`, `MTLClearColor`, `MTLResourceOptions` |

Frameworks depend on each other the way Apple's do: everything on `objc`; `appkit` on `foundation`, `coregraphics` and `quartzcore`; `quartzcore` on `metal`. Metal never imports QuartzCore: a command buffer presents any `MTLDrawable`, and `CAMetalDrawable` is one.

## Example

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

    let win = NSWindow.new(mtm, CGRect.new(100.0, 100.0, 800.0, 600.0), NS_WINDOW_STYLE_TITLED | NS_WINDOW_STYLE_CLOSABLE).unwrap()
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

## Layout

```
darwin.vs              the root package: a map of the packages, nothing to import
objc/                  the runtime
  objc.vs              runtime FFI, MainThread
  class.vs             Class, Sel, ObjcClass
  classbuilder.vs      subclasses defined at runtime
  send.vs              typed objc_msgSend calls
  retained.vs pool.vs block.vs
<framework>/           one directory per Apple framework, named as Apple names it, in lowercase
  <framework>.vs       the package's overview, its @link, and anything its classes share
  <class>.vs           one file per class (or small family), with its constants and cached selectors
tests/                 one package, darwin_tests, with a file per framework
```

### Adding a framework

1. Make `<framework>/` with `<framework>.vs` holding the overview comment and `package <framework>`. Put the framework's `@link(name = "...", kind = "framework")` on the extern block that needs it.
2. Give each class its own file named after it without the prefix (`NSWindow` is `window.vs`). Keep the class's constants, cached `CLS_`/`SEL_` statics and typed `objc_msgSend` aliases in that file.
3. Keep Apple's names for classes and constants. C functions drop the framework prefix and become camelCase (`CGWarpMouseCursorPosition` is `warpMouseCursorPosition`).
4. Mark platform-specific items `@cfg(target_os = "macos")` (AppKit) or `@cfg(any(target_os = "macos", target_os = "ios"))` (shared frameworks), so the module still builds elsewhere.
5. Import other frameworks only in the direction Apple's headers do.
6. Add `tests/<framework>_tests.vs` and a row to the table above.

## Testing

```bash
vertex test
```

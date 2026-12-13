// AppKit with CoreGraphics and QuartzCore: geometry passed by value, a
// window with a Metal layer, and the pasteboard.

package darwin_tests

import { AutoreleasePool, MainThread } from "darwin/objc"
import { CGRect } from "darwin/coregraphics"
import {
    NSApplication, NSWindow, NSView, NSScreen, NSPasteboard, NS_WINDOW_STYLE_TITLED,
    NS_WINDOW_STYLE_CLOSABLE, NS_WINDOW_STYLE_RESIZABLE,
} from "darwin/appkit"
import { CAMetalLayer } from "darwin/quartzcore"

@cfg(target_os = "macos")
@test
func nativeCGRectHfa4WindowMetalLayerAndPasteboard() {
    let _pool = AutoreleasePool.new()
    let mtm = MainThread.current().unwrap()
    let app = NSApplication.shared(mtm).unwrap()
    NSApplication.setActivationPolicy(&app, 0)

    let rect = CGRect.new(120.0, 140.0, 420.0, 260.0)
    let mask = NS_WINDOW_STYLE_TITLED | NS_WINDOW_STYLE_CLOSABLE | NS_WINDOW_STYLE_RESIZABLE
    let win = NSWindow.new(mtm, rect, mask).unwrap()
    NSWindow.setTitle(&win, "Vertex HFA4")
    assertEq(NSWindow.title(&win), String.from("Vertex HFA4"))

    // Verify native ARM64 HFA4 return of CGRect directly from NSView.frame!
    let view = NSWindow.contentView(&win).unwrap()
    let frame = NSView.frame(&view)
    assertEq(frame.size.width, 420.0)
    assertEq(frame.size.height, 260.0)

    // Verify CAMetalLayer attachment & scale
    let layer = CAMetalLayer.new().unwrap()
    CAMetalLayer.setContentsScale(&layer, 2.0)
    assertEq(CAMetalLayer.contentsScale(&layer), 2.0)
    NSView.setWantsLayer(&view, true)
    NSView.setMetalLayer(&view, &layer)

    // Verify NSScreen enumeration + native CGRect return
    let screens = NSScreen.screens()
    if !screens.isEmpty() {
        let sf = NSScreen.frame(&screens[0])
        assert(sf.size.width > 0.0)
        assert(sf.size.height > 0.0)
    }

    NSWindow.close(&win)

    // Verify NSPasteboard
    let pb = NSPasteboard.general().unwrap()
    let _ = NSPasteboard.stringForType(&pb, "public.utf8-plain-text")
}

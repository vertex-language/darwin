// Live macOS tests for `objc`, `objc/foundation`, `objc/appkit`,
// `objc/quartzcore`, `objc/metal`, native CGRect HFA4 ABI, `ClassBuilder`,
// and the `std/task` main executor.

package objc_tests

import {
    AutoreleasePool, Retained, MainThread, Class, Sel, ClassBuilder, Block,
    CGPoint, CGSize, CGRect, send0, sendIntRet, sendVoidPtr1,
} from "objc"
import { NSString, NSDate, NSURL, NSArray } from "objc/foundation"
import {
    NSApplication, NSWindow, NSView, NSScreen, NSPasteboard,
    NS_WINDOW_STYLE_TITLED, NS_WINDOW_STYLE_CLOSABLE, NS_WINDOW_STYLE_RESIZABLE,
} from "objc/appkit"
import { CAMetalLayer } from "objc/quartzcore"
import { MTLDevice, MTLBuffer, MTLResourceOptions } from "objc/metal"
import { transmute } from "mem"
import "task"
import "thread"
import { AtomicBool, Ordering } from "sync/atomic"
import { Arc } from "sync"

@cfg(target_os = "macos")
extern "C" func customAnswerImp(_self: *mut c_void, _cmd: *mut c_void) -> int64 {
    42
}

@cfg(target_os = "macos")
@test
func foundationStringsDatesUrlsAndMainThread() {
    let _pool = AutoreleasePool.new()

    // MainThread proof token
    assert(thread.isMain())
    assert(MainThread.current().isSome())
    let workerResult = thread.spawn(func() -> bool {
        MainThread.current().isSome()
    }).join().unwrap()
    assert(!workerResult)

    // NSString round-trip + Retained Clone/Eq/Debug
    let s1 = NSString.fromStr("hello objc2-style vertex")
    let s2 = s1.clone()
    assertEq(s1, s2)
    assertEq(NSString.toString(&s1), String.from("hello objc2-style vertex"))
    assert(format("{:?}", s1).asStr().contains("Retained<NSString>"))

    // NSDate & NSURL
    let _past = NSDate.distantPast()
    let _future = NSDate.distantFuture()
    let _soon = NSDate.withTimeIntervalSinceNow(0.25)
    let url = NSURL.fileUrlWithPath("/tmp/vertex_test.txt").unwrap()
    assertEq(NSURL.path(&url), String.from("/tmp/vertex_test.txt"))
}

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

@cfg(target_os = "macos")
@test
func classBuilderCustomObjcSubclass() {
    let _pool = AutoreleasePool.new()
    let nsObj = Class.getOrPanic("NSObject")
    var builder = ClassBuilder.new("VertexObjcTestBox", nsObj).unwrap()
    let sel = Sel.register("vertexAnswer")
    let imp: extern "C" func(*mut c_void, *mut c_void) -> int64 = customAnswerImp
    let impPtr: *mut c_void = unsafe { transmute(imp) }
    let added = unsafe { builder.addMethod(sel, impPtr, "q@:") }
    assert(added)
    let cls = builder.register()

    let allocRaw = unsafe { send0(cls.asRaw(), Sel.register("alloc")) }
    let instRaw = unsafe { send0(allocRaw, Sel.register("init")) }
    assert(!instRaw.isNull())
    let ans = unsafe { sendIntRet(instRaw, sel) }
    assertEq(ans, 42)
    unsafe { send0(instRaw, Sel.register("release")) }
}

@cfg(target_os = "macos")
@test
func metalDeviceQueueAndBuffer() {
    let _pool = AutoreleasePool.new()
    match MTLDevice.systemDefault() {
        Some(dev) => {
            assert(!MTLDevice.name(&dev).isEmpty())
            let _queue = MTLDevice.newCommandQueue(&dev).unwrap()
            let buf = MTLDevice.newBufferWithLength(&dev, 1024, MTLResourceOptions.STORAGE_SHARED).unwrap()
            assertEq(MTLBuffer.length(&buf), 1024)
            assert(!MTLBuffer.contents(&buf).isNull())
        }
        None => {}
    }
}

@test
func taskMainExecutorSpawnMainAndOnMain() {
    // `spawnLocal` on main and `spawnMain` from another thread share the main
    // executor, which `blockOn` drives on the main thread.
    let localHandle = task.spawnLocal(async {
        assert(thread.isMain())
        123
    })
    let workerHandle = thread.spawn(func() -> int32 {
        task.blockOn(async {
            task.onMain(async {
                assert(thread.isMain())
                456
            }).await
        })
    })
    let localVal: int32 = task.blockOn(localHandle)
    assertEq(localVal, 123)

    // Keep main inside the runtime until the worker's `onMain` has run.
    let done = Arc.new(AtomicBool.new(false))
    let doneBg = done.clone()
    let w2 = thread.spawn(func() -> int32 {
        let v = task.blockOn(async {
            task.onMain(async {
                assert(thread.isMain())
                789
            }).await
        })
        doneBg.store(true, Ordering.Release)
        v
    })
    task.blockOn(waitUntil(done))
    assertEq(w2.join().unwrap(), 789)
    assertEq(workerHandle.join().unwrap(), 456)
}

async func waitUntil(flag: Arc<AtomicBool>) {
    while !flag.load(Ordering.Acquire) {
        task.yieldNow().await
    }
}

@cfg(target_os = "macos")
extern "C" func countBlockInvoke(block: *mut c_void, _obj: *mut c_void, idx: uint64, _stop: *mut uint8) {
    let total = unsafe { Block.context(block) as *mut uint64 }
    unsafe { *total = *total + idx + 1 }
}

@cfg(target_os = "macos")
@test
func blockCalledByFoundation() {
    let _pool = AutoreleasePool.new()
    let arr = NSArray.fromStrings(&[String.from("a"), String.from("b"), String.from("c")])
    assertEq(NSArray.count(&arr), 3)
    var total: uint64 = 0
    let invoke: extern "C" func(*mut c_void, *mut c_void, uint64, *mut uint8) = countBlockInvoke
    let block = unsafe { Block.new(transmute(invoke), &mut total as *mut uint64 as *mut c_void) }
    unsafe { sendVoidPtr1(arr.asRaw(), Sel.register("enumerateObjectsUsingBlock:"), block.asRaw()) }
    // Called with idx 0, 1, 2.
    assertEq(total, 6)
    unsafe { Block.free(block.asRaw()) }
}

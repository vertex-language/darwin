// The Objective-C runtime: subclasses built at runtime, blocks, and the
// main-thread executor.

package darwin_tests

import {
    AutoreleasePool, Class, Sel, ClassBuilder, Block, send0, sendIntRet, sendVoidPtr1,
} from "darwin/objc"
import { NSArray } from "darwin/foundation"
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

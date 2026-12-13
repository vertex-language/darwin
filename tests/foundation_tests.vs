// Foundation: strings, dates, URLs, and the main-thread proof.

package darwin_tests

import { AutoreleasePool, Retained, MainThread } from "darwin/objc"
import { NSString, NSDate, NSURL } from "darwin/foundation"
import "thread"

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

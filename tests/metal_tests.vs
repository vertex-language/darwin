// Metal: the default device, a command queue and a buffer.

package darwin_tests

import { AutoreleasePool } from "darwin/objc"
import { MTLDevice, MTLBuffer, MTLResourceOptions } from "darwin/metal"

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

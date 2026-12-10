// Objective-C blocks (`objc.Block`): the closures AppKit takes for completion
// handlers, such as `NSSavePanel.beginWithCompletionHandler:`.

package objc

import { Box } from "boxed"
import { nullMut } from "ptr"

@cfg(any(target_os = "macos", target_os = "ios"))
unsafe extern "C" {
    @linkName("_NSConcreteGlobalBlock")
    static NS_CONCRETE_GLOBAL_BLOCK: uint8
}

/// The block ABI's descriptor: no copy or dispose helpers, just the size.
@repr(C)
struct BlockDescriptor {
    reserved: uint64
    size: uint64
}

/// A block literal with one pointer of captured state after the standard
/// header (Clang's block ABI).
@repr(C)
struct BlockLiteral {
    isa: *const uint8
    flags: int32
    reserved: int32
    invoke: *mut c_void
    descriptor: *const BlockDescriptor
    context: *mut c_void
}

/// `BLOCK_IS_GLOBAL`: the runtime never copies or frees the block.
const BLOCK_IS_GLOBAL: int32 = 1 << 28

static DESCRIPTOR: BlockDescriptor = BlockDescriptor { reserved: 0, size: 40 }

/// An Objective-C block that calls a C function with one pointer of
/// context. Pass `asRaw()` wherever an API takes a block.
///
/// `invoke` is an `extern "C"` function whose first argument is the block
/// itself, followed by the block's own parameters; it reads its context with
/// `Block.context(block)`. For example, a `void (^)(NSModalResponse)`
/// completion handler is `extern "C" func(block: *mut c_void, response: int64)`.
///
/// The block is marked global, so the runtime never copies or frees it; it
/// lives until `free` is called. The runtime still reads its header when it
/// releases it, which can be after `invoke` returns, so only free a block
/// once the API is known to be done with it. A one-shot completion handler
/// can simply be left alive: it is 40 bytes.
public struct Block {
    raw: *mut c_void
}

implement Block {
    /// Makes a block that calls `invoke` with `context`.
    @cfg(any(target_os = "macos", target_os = "ios"))
    public unsafe func new(invoke: *mut c_void, context: *mut c_void) -> Block {
        let literal = Box.new(BlockLiteral {
            isa: unsafe { &NS_CONCRETE_GLOBAL_BLOCK as *const uint8 },
            flags: BLOCK_IS_GLOBAL,
            reserved: 0,
            invoke,
            descriptor: &DESCRIPTOR as *const BlockDescriptor,
            context,
        })
        Block { raw: Box.intoRaw(literal) as *mut c_void }
    }

    @cfg(not(any(target_os = "macos", target_os = "ios")))
    public unsafe func new(_invoke: *mut c_void, _context: *mut c_void) -> Block {
        Block { raw: nullMut<c_void>() }
    }

    /// The block pointer to pass to Objective-C.
    public func asRaw(&self) -> *mut c_void { self.raw }

    /// The context a block made by `Block.new` carries; call it from `invoke`.
    public unsafe func context(block: *mut c_void) -> *mut c_void {
        unsafe { (*(block as *mut BlockLiteral)).context }
    }

    /// Frees a block made by `Block.new`. Nothing may use it afterwards.
    public unsafe func free(block: *mut c_void) {
        if !block.isNull() {
            let _literal = unsafe { Box.fromRaw(block as *mut BlockLiteral) }
        }
    }
}

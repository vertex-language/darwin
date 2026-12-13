// `NSOpenPanel` and `NSSavePanel`, as `NSFilePanel`.

package appkit

import { OnceLock } from "sync"
import {
    ObjcClass, Retained, MainThread, Class, Sel, Block, send0, sendVoidPtr1, sendVoidBool,
    sendIntRet, sendVoidPtr2,
} from "darwin/objc"
import { NSString, NSURL, NSArray } from "darwin/foundation"

public const NS_MODAL_RESPONSE_OK: int64 = 1

@cfg(target_os = "macos")
static CLS_NSOPENPANEL: OnceLock<Class> = OnceLock.new()

@cfg(target_os = "macos")
static CLS_NSSAVEPANEL: OnceLock<Class> = OnceLock.new()

public struct NSFilePanel

implement ObjcClass for NSFilePanel {
    func className() -> &static string { "NSSavePanel" }
}

implement NSFilePanel {
    @cfg(target_os = "macos")
    public func openPanel(_mtm: MainThread, chooseFiles: bool, chooseDirs: bool) -> Option<Retained<NSFilePanel>> {
        let cls = CLS_NSOPENPANEL.getOrInit(func() -> Class { Class.getOrPanic("NSOpenPanel") })
        let raw = unsafe { send0(cls.asRaw(), Sel.register("openPanel")) }
        if raw.isNull() { return None }
        unsafe {
            sendVoidBool(raw, Sel.register("setCanChooseFiles:"), chooseFiles)
            sendVoidBool(raw, Sel.register("setCanChooseDirectories:"), chooseDirs)
            sendVoidBool(raw, Sel.register("setAllowsMultipleSelection:"), false)
        }
        unsafe { Retained<NSFilePanel>.retain(raw) }
    }

    @cfg(target_os = "macos")
    public func savePanel(_mtm: MainThread) -> Option<Retained<NSFilePanel>> {
        let cls = CLS_NSSAVEPANEL.getOrInit(func() -> Class { Class.getOrPanic("NSSavePanel") })
        let raw = unsafe { send0(cls.asRaw(), Sel.register("savePanel")) }
        unsafe { Retained<NSFilePanel>.retain(raw) }
    }

    @cfg(target_os = "macos")
    public func setTitle(panel: &Retained<NSFilePanel>, title: &string) {
        let ns = NSString.fromStr(title)
        unsafe { sendVoidPtr1(panel.asRaw(), Sel.register("setTitle:"), ns.asRaw()) }
    }

    @cfg(target_os = "macos")
    public func setNameFieldStringValue(panel: &Retained<NSFilePanel>, name: &string) {
        let ns = NSString.fromStr(name)
        unsafe { sendVoidPtr1(panel.asRaw(), Sel.register("setNameFieldStringValue:"), ns.asRaw()) }
    }

    @cfg(target_os = "macos")
    public func setDirectoryPath(panel: &Retained<NSFilePanel>, dir: &string) {
        match NSURL.fileUrlWithPath(dir) {
            Some(url) => unsafe { sendVoidPtr1(panel.asRaw(), Sel.register("setDirectoryURL:"), url.asRaw()) }
            None => {}
        }
    }

    @cfg(target_os = "macos")
    public func runModal(panel: &Retained<NSFilePanel>) -> Option<string> {
        let resp = unsafe { sendIntRet(panel.asRaw(), Sel.register("runModal")) }
        if resp != 1 {
            return None
        }
        let urlRaw = unsafe { send0(panel.asRaw(), Sel.register("URL")) }
        match unsafe { Retained<NSURL>.retain(urlRaw) } {
            Some(url) => {
                let p = NSURL.path(&url)
                if p.isEmpty() { None } else { Some(p) }
            }
            None => None
        }
    }

    @cfg(target_os = "macos")
    public func setAllowsMultipleSelection(panel: &Retained<NSFilePanel>, multiple: bool) {
        unsafe { sendVoidBool(panel.asRaw(), Sel.register("setAllowsMultipleSelection:"), multiple) }
    }

    @cfg(target_os = "macos")
    public func setCanCreateDirectories(panel: &Retained<NSFilePanel>, can: bool) {
        unsafe { sendVoidBool(panel.asRaw(), Sel.register("setCanCreateDirectories:"), can) }
    }

    /// Limits choices to these file extensions (`setAllowedFileTypes:`).
    @cfg(target_os = "macos")
    public func setAllowedExtensions(panel: &Retained<NSFilePanel>, extensions: &[string]) {
        let arr = NSArray.fromStrings(extensions)
        unsafe { sendVoidPtr1(panel.asRaw(), Sel.register("setAllowedFileTypes:"), arr.asRaw()) }
    }

    /// The chosen paths after an OK response: every URL of an open panel,
    /// or the one URL of a save panel.
    @cfg(target_os = "macos")
    public func chosenPaths(panel: &Retained<NSFilePanel>) -> Vec<string> {
        var out: Vec<string> = Vec.new()
        let urlsSel = Sel.register("URLs")
        if unsafe { objcRespondsTo(panel.asRaw(), urlsSel) } {
            let arrRaw = unsafe { send0(panel.asRaw(), urlsSel) }
            match unsafe { Retained<NSArray>.retain(arrRaw) } {
                Some(arr) => {
                    let n = NSArray.count(&arr)
                    var i: uint64 = 0
                    while i < n {
                        match unsafe { Retained<NSURL>.retain(NSArray.objectAtIndexRaw(&arr, i)) } {
                            Some(url) => out.push(NSURL.path(&url))
                            None => {}
                        }
                        i += 1
                    }
                }
                None => {}
            }
            return out
        }
        let urlRaw = unsafe { send0(panel.asRaw(), Sel.register("URL")) }
        match unsafe { Retained<NSURL>.retain(urlRaw) } {
            Some(url) => out.push(NSURL.path(&url))
            None => {}
        }
        out
    }

    /// Runs the panel app-modally and returns the `NSModalResponse`.
    @cfg(target_os = "macos")
    public func runModalResponse(panel: &Retained<NSFilePanel>) -> int64 {
        unsafe { sendIntRet(panel.asRaw(), Sel.register("runModal")) }
    }

    /// Shows the panel as a sheet on `win`; `handler` is a
    /// `void (^)(NSModalResponse)` block.
    @cfg(target_os = "macos")
    public func beginSheet(panel: &Retained<NSFilePanel>, win: &Retained<NSWindow>, handler: &Block) {
        unsafe { sendVoidPtr2(panel.asRaw(), Sel.register("beginSheetModalForWindow:completionHandler:"), win.asRaw(), handler.asRaw()) }
    }

    /// Shows the panel modelessly; `handler` is a `void (^)(NSModalResponse)` block.
    @cfg(target_os = "macos")
    public func begin(panel: &Retained<NSFilePanel>, handler: &Block) {
        unsafe { sendVoidPtr1(panel.asRaw(), Sel.register("beginWithCompletionHandler:"), handler.asRaw()) }
    }
}

// `NSAlert`: modal and sheet alerts.

package appkit

import { OnceLock } from "sync"
import {
    ObjcClass, Retained, MainThread, Class, Sel, Block, send0, sendPtr1, sendVoidPtr1,
    sendIntRet, sendVoidUint, sendVoidPtr2,
} from "darwin/objc"
import { NSString } from "darwin/foundation"

public const NS_ALERT_STYLE_WARNING: uint64 = 0

public const NS_ALERT_STYLE_INFORMATIONAL: uint64 = 1

public const NS_ALERT_STYLE_CRITICAL: uint64 = 2

public const NS_ALERT_FIRST_BUTTON_RETURN: int64 = 1000

@cfg(target_os = "macos")
static CLS_NSALERT: OnceLock<Class> = OnceLock.new()

@cfg(target_os = "macos")
static SEL_INIT: OnceLock<Sel> = OnceLock.new()

public struct NSAlert

implement ObjcClass for NSAlert {
    func className() -> &static string { "NSAlert" }
}

implement NSAlert {
    @cfg(target_os = "macos")
    public func new(_mtm: MainThread) -> Option<Retained<NSAlert>> {
        let cls = CLS_NSALERT.getOrInit(func() -> Class { Class.getOrPanic("NSAlert") })
        let allocSel = SEL_ALLOC.getOrInit(func() -> Sel { Sel.register("alloc") })
        let initSel = SEL_INIT.getOrInit(func() -> Sel { Sel.register("init") })
        let allocated = unsafe { send0(cls.asRaw(), *allocSel) }
        if allocated.isNull() { return None }
        let raw = unsafe { send0(allocated, *initSel) }
        unsafe { Retained<NSAlert>.fromRaw(raw) }
    }

    @cfg(target_os = "macos")
    public func setMessageText(alert: &Retained<NSAlert>, text: &string) {
        let ns = NSString.fromStr(text)
        unsafe { sendVoidPtr1(alert.asRaw(), Sel.register("setMessageText:"), ns.asRaw()) }
    }

    @cfg(target_os = "macos")
    public func setInformativeText(alert: &Retained<NSAlert>, text: &string) {
        let ns = NSString.fromStr(text)
        unsafe { sendVoidPtr1(alert.asRaw(), Sel.register("setInformativeText:"), ns.asRaw()) }
    }

    @cfg(target_os = "macos")
    public func setAlertStyle(alert: &Retained<NSAlert>, style: uint64) {
        unsafe { sendVoidUint(alert.asRaw(), Sel.register("setAlertStyle:"), style) }
    }

    @cfg(target_os = "macos")
    public func addButtonWithTitle(alert: &Retained<NSAlert>, title: &string) {
        let ns = NSString.fromStr(title)
        let _ = unsafe { sendPtr1(alert.asRaw(), Sel.register("addButtonWithTitle:"), ns.asRaw()) }
    }

    /// Runs the modal alert and returns `true` if the first button was clicked.
    @cfg(target_os = "macos")
    public func runModal(alert: &Retained<NSAlert>) -> int64 {
        unsafe { sendIntRet(alert.asRaw(), Sel.register("runModal")) }
    }

    /// Shows the alert as a sheet on `win`; `handler` is a
    /// `void (^)(NSModalResponse)` block.
    @cfg(target_os = "macos")
    public func beginSheet(alert: &Retained<NSAlert>, win: &Retained<NSWindow>, handler: &Block) {
        unsafe { sendVoidPtr2(alert.asRaw(), Sel.register("beginSheetModalForWindow:completionHandler:"), win.asRaw(), handler.asRaw()) }
    }
}

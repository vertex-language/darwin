// `NSMenu` and `NSMenuItem`.

package appkit

import { nullMut } from "ptr"
import {
    ObjcClass, Retained, Class, Sel, send0, sendPtr1, sendVoidPtr1, sendVoidUint, sendPtr3,
} from "darwin/objc"
import { NSString } from "darwin/foundation"

public struct NSMenu

implement ObjcClass for NSMenu {
    func className() -> &static string { "NSMenu" }
}

implement NSMenu {
    @cfg(target_os = "macos")
    public func new(title: &string) -> Retained<NSMenu> {
        let cls = Class.getOrPanic("NSMenu")
        let allocated = unsafe { send0(cls.asRaw(), Sel.register("alloc")) }
        let ns = NSString.fromStr(title)
        let raw = unsafe { sendPtr1(allocated, Sel.register("initWithTitle:"), ns.asRaw()) }
        unsafe { Retained<NSMenu>.fromRaw(raw).unwrap() }
    }

    @cfg(target_os = "macos")
    public func addItem(menu: &Retained<NSMenu>, item: &Retained<NSMenuItem>) {
        unsafe { sendVoidPtr1(menu.asRaw(), Sel.register("addItem:"), item.asRaw()) }
    }
}

public struct NSMenuItem

implement ObjcClass for NSMenuItem {
    func className() -> &static string { "NSMenuItem" }
}

implement NSMenuItem {
    /// A menu item that sends `action` up the responder chain, with a
    /// Command-key equivalent (`""` for none).
    @cfg(target_os = "macos")
    public func new(title: &string, action: Option<Sel>, keyEquivalent: &string) -> Retained<NSMenuItem> {
        let cls = Class.getOrPanic("NSMenuItem")
        let allocated = unsafe { send0(cls.asRaw(), Sel.register("alloc")) }
        let nsTitle = NSString.fromStr(title)
        let nsKey = NSString.fromStr(keyEquivalent)
        let actionRaw = match action {
            Some(a) => a.asRaw()
            None => nullMut<c_void>()
        }
        let raw = unsafe {
            sendPtr3(allocated, Sel.register("initWithTitle:action:keyEquivalent:"), nsTitle.asRaw(), actionRaw, nsKey.asRaw())
        }
        unsafe { Retained<NSMenuItem>.fromRaw(raw).unwrap() }
    }

    @cfg(target_os = "macos")
    public func separator() -> Retained<NSMenuItem> {
        let cls = Class.getOrPanic("NSMenuItem")
        let raw = unsafe { send0(cls.asRaw(), Sel.register("separatorItem")) }
        unsafe { Retained<NSMenuItem>.retain(raw).unwrap() }
    }

    @cfg(target_os = "macos")
    public func setSubmenu(item: &Retained<NSMenuItem>, menu: &Retained<NSMenu>) {
        unsafe { sendVoidPtr1(item.asRaw(), Sel.register("setSubmenu:"), menu.asRaw()) }
    }

    /// Sets the key-equivalent modifier mask (`NS_EVENT_MOD_*`).
    @cfg(target_os = "macos")
    public func setKeyEquivalentModifierMask(item: &Retained<NSMenuItem>, mask: uint64) {
        unsafe { sendVoidUint(item.asRaw(), Sel.register("setKeyEquivalentModifierMask:"), mask) }
    }
}

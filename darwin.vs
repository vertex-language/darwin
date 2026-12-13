// Apple platform bindings for Vertex: the Objective-C runtime and Apple's
// frameworks, one package per framework.
//
// | Import                  | Framework                                       |
// | ----------------------- | ----------------------------------------------- |
// | `"darwin/objc"`         | the Objective-C runtime                         |
// | `"darwin/coregraphics"` | CoreGraphics: geometry, display services        |
// | `"darwin/foundation"`   | Foundation: strings, dates, URLs, run loops     |
// | `"darwin/appkit"`       | AppKit: the app, windows, views, events, panels |
// | `"darwin/quartzcore"`   | QuartzCore: Metal layers, display links         |
// | `"darwin/metal"`        | Metal: devices, command buffers, buffers        |
//
// This root package is the map; import the framework you need.

package darwin

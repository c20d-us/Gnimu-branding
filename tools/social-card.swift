// Draw the 1200x630 Gnimu Labs social card: the icon, the white Gnimu Labs
// wordmark and a tagline on navy (macOS).
// Usage: swift tools/social-card.swift png/gnimu-icon-default-1024.png wordmark/gnimu-labs-wordmark-transparent-white.svg social/gnimu-labs-social-card.png "Open-source motorsports telemetry"
import AppKit
let a = CommandLine.arguments
let icon = NSImage(contentsOfFile: a[1])!, word = NSImage(contentsOfFile: a[2])!
let W = 1200, H = 630
let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: W, pixelsHigh: H, bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
rep.size = NSSize(width: W, height: H)
NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
NSColor(srgbRed: 0x0B/255.0, green: 0x1E/255.0, blue: 0x38/255.0, alpha: 1).setFill()
NSRect(x: 0, y: 0, width: W, height: H).fill()
icon.draw(in: NSRect(x: 60, y: 140, width: 350, height: 350))
let ww = 690.0, wh = ww * word.size.height / word.size.width
word.draw(in: NSRect(x: 440, y: 300, width: ww, height: wh))
let attrs: [NSAttributedString.Key: Any] = [.font: NSFont.systemFont(ofSize: 40, weight: .medium), .foregroundColor: NSColor(srgbRed: 0xC3/255.0, green: 0xCE/255.0, blue: 0xDD/255.0, alpha: 1)]
(a[4] as NSString).draw(at: NSPoint(x: 462, y: 190), withAttributes: attrs)
NSGraphicsContext.current = nil
try! rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: a[3]))

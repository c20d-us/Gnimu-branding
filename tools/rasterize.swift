// Rasterize an SVG to PNG at a given pixel width (macOS).
import AppKit
// raster.swift in.svg out.png width
let a = CommandLine.arguments
guard let img = NSImage(contentsOfFile: a[1]) else { print("cannot load"); exit(1) }
let Wd = Int(a[3])!, Ht = Int(Double(Wd) * img.size.height / img.size.width)
let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: Wd, pixelsHigh: Ht, bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
rep.size = NSSize(width: Wd, height: Ht)
NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
img.draw(in: NSRect(x: 0, y: 0, width: Wd, height: Ht))
NSGraphicsContext.current = nil
try! rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: a[2]))

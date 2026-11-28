// Generate the Gnimu Labs wordmark SVGs: the Gnimu wordmark followed by
// " labs" set in the same font, size, baseline and letter spacing.
//
// The Gnimu wordmark is Fredoka SemiBold, scaled 0.2 (200px per 1000-unit em),
// baseline at y=156, starting at x=20, with letter spacing tightened by 20
// font units (4px) per letter.
//
// Usage: swift tools/labs-wordmark.swift wordmark/gnimu-wordmark-transparent-navy.svg path/to/Fredoka-SemiBold.ttf wordmark
import CoreText
import Foundation

let args = CommandLine.arguments
let source = try! String(contentsOfFile: args[1], encoding: .utf8)
let fontURL = URL(fileURLWithPath: args[2]) as CFURL
let outDir = args[3]

let scale = 0.2, baseline = 156.0, tracking = -4.0, margin = 20.0, height = 220.0
// Where the Gnimu wordmark's last letter ends, including tracking, in canvas units
let gnimuEnd = 548.0

// The Gnimu wordmark's own outline, kept exactly as it is
let gnimuPath = source.range(of: #"\bd="([^"]+)""#, options: .regularExpression)
    .map { String(source[$0].dropFirst(3).dropLast()) }!

let desc = (CTFontManagerCreateFontDescriptorsFromURL(fontURL) as! [CTFontDescriptor])[0]
let font = CTFontCreateWithFontDescriptor(desc, 1000, nil)

func n(_ v: Double) -> String {
    var s = String(format: "%.2f", v)
    while s.hasSuffix("0") { s.removeLast() }
    if s.hasSuffix(".") { s.removeLast() }
    return s
}

var labsPath = ""
var x = gnimuEnd
for ch in " labs".utf16 {
    var c = ch, g: CGGlyph = 0, adv = CGSize.zero
    CTFontGetGlyphsForCharacters(font, &c, &g, 1)
    CTFontGetAdvancesForGlyphs(font, .horizontal, &g, &adv, 1)
    x += tracking  // the same tightening as between the letters of "gnimu"
    let ox = x
    func p(_ pt: CGPoint) -> String { "\(n(ox + scale * Double(pt.x))) \(n(baseline - scale * Double(pt.y)))" }
    CTFontCreatePathForGlyph(font, g, nil)?.applyWithBlock { e in
        let pts = e.pointee.points
        switch e.pointee.type {
        case .moveToPoint: labsPath += "M" + p(pts[0])
        case .addLineToPoint: labsPath += "L" + p(pts[0])
        case .addQuadCurveToPoint: labsPath += "Q" + p(pts[0]) + " " + p(pts[1])
        case .addCurveToPoint: labsPath += "C" + p(pts[0]) + " " + p(pts[1]) + " " + p(pts[2])
        case .closeSubpath: labsPath += "Z"
        @unknown default: break
        }
    }
    x += scale * Double(adv.width)
}
let width = (x + margin).rounded(.up)

let navy = "#0B1E38", white = "#F4F6F8", cream = "#FAF7F0"
for (name, fg, bg) in [("transparent-navy", navy, nil), ("transparent-white", white, nil),
                       ("navy-on-light", navy, cream), ("white-on-navy", white, navy)] as [(String, String, String?)] {
    let rect = bg.map { "<rect width=\"\(n(width))\" height=\"\(n(height))\" fill=\"\($0)\"/>" } ?? ""
    let svg = "<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 \(n(width)) \(n(height))\">\(rect)"
        + "<path d=\"\(gnimuPath)\(labsPath)\" fill=\"\(fg)\"/></svg>\n"
    try! svg.write(toFile: "\(outDir)/gnimu-labs-wordmark-\(name).svg", atomically: true, encoding: .utf8)
}
print("width \(n(width)) x \(n(height))")

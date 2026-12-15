// Run from the website root on macOS:
// swift design/render-social-card.swift
// Draws into an offscreen bitmap; no app or browser window is opened.
import AppKit

let width = 1200
let height = 630
let bitmap = NSBitmapImageRep(
    bitmapDataPlanes: nil, pixelsWide: width, pixelsHigh: height,
    bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true,
    isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0
)!
let context = NSGraphicsContext(bitmapImageRep: bitmap)!
NSGraphicsContext.saveGraphicsState()
context.cgContext.translateBy(x: 0, y: CGFloat(height))
context.cgContext.scaleBy(x: 1, y: -1)
NSGraphicsContext.current = NSGraphicsContext(cgContext: context.cgContext, flipped: true)
NSGraphicsContext.current!.imageInterpolation = .high

func color(_ hex: UInt32) -> NSColor {
    NSColor(srgbRed: CGFloat((hex >> 16) & 255) / 255,
            green: CGFloat((hex >> 8) & 255) / 255,
            blue: CGFloat(hex & 255) / 255, alpha: 1)
}

func text(_ string: String, x: CGFloat, y: CGFloat, size: CGFloat,
          weight: NSFont.Weight = .regular, tracking: CGFloat = 0,
          foreground: NSColor = .white) {
    let base = NSFont.systemFont(ofSize: size, weight: weight)
    let font = NSFont(descriptor: base.fontDescriptor.withDesign(.rounded)!, size: size)!
    (string as NSString).draw(at: NSPoint(x: x, y: y), withAttributes: [
        .font: font, .foregroundColor: foreground, .kern: tracking
    ])
}

func image(_ path: String, in rect: NSRect) {
    guard let image = NSImage(contentsOfFile: path) else {
        fatalError("Could not load \(path)")
    }
    image.draw(in: rect, from: .zero, operation: .sourceOver,
               fraction: 1, respectFlipped: true, hints: [.interpolation: NSImageInterpolation.high])
}

color(0x6545e8).setFill()
NSRect(x: 0, y: 0, width: width, height: height).fill()

NSGraphicsContext.saveGraphicsState()
NSBezierPath(roundedRect: NSRect(x: 68, y: 54, width: 58, height: 58),
             xRadius: 15, yRadius: 15).addClip()
image("assets/site/icon.png", in: NSRect(x: 68, y: 54, width: 58, height: 58))
NSGraphicsContext.restoreGraphicsState()
text("artbox", x: 141, y: 59, size: 37, weight: .heavy, tracking: -1.7)


text("For the art", x: 65, y: 175, size: 88, weight: .heavy, tracking: -1)
text("you can’t", x: 65, y: 269, size: 88, weight: .heavy, tracking: -1)
text("part with.", x: 65, y: 363, size: 88, weight: .heavy, tracking: -1)
text("artbox.app", x: 70, y: 538, size: 28, weight: .semibold)

func printDrawing(age: Int, x: CGFloat, y: CGFloat, angle: CGFloat) {
    NSGraphicsContext.saveGraphicsState()
    let position = NSAffineTransform()
    position.translateX(by: x, yBy: y)
    position.rotate(byDegrees: angle)
    position.scale(by: 0.93)
    position.concat()
    let shadow = NSShadow()
    shadow.shadowColor = color(0x22105b).withAlphaComponent(0.28)
    shadow.shadowOffset = NSSize(width: 0, height: -12)
    shadow.shadowBlurRadius = 20
    shadow.set()
    NSColor.white.setFill()
    NSBezierPath(roundedRect: NSRect(x: -163, y: -187, width: 326, height: 374),
                 xRadius: 5, yRadius: 5).fill()
    NSShadow().set()
    image("assets/site/marmalade-\(age).webp", in: NSRect(x: -150, y: -174, width: 300, height: 300))
    let pen = NSFont(name: "BradleyHandITCTT-Bold", size: 31) ?? .systemFont(ofSize: 30)
    let label = NSAttributedString(string: "Mia, age \(age)", attributes: [.font: pen, .foregroundColor: color(0x211e30)])
    label.draw(at: NSPoint(x: -label.size().width / 2, y: 136))
    NSGraphicsContext.restoreGraphicsState()
}

printDrawing(age: 3, x: 681, y: 263, angle: -8)
printDrawing(age: 9, x: 974, y: 360, angle: 7)
image("assets/site/star.webp", in: NSRect(x: 952, y: 48, width: 118, height: 112))

NSGraphicsContext.restoreGraphicsState()
let output = URL(fileURLWithPath: "assets/site/artbox-social-v2.png")
try bitmap.representation(using: .png, properties: [:])!.write(to: output)
print("Rendered \(width) × \(height) social card: \(output.path)")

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

// Soft arch behind the actual app screenshot.
NSGraphicsContext.saveGraphicsState()
let backdropTransform = AffineTransform(
    translationByX: 961, byY: 315
)
(backdropTransform as NSAffineTransform).concat()
let backdropRotation = NSAffineTransform()
backdropRotation.rotate(byDegrees: 6)
backdropRotation.concat()
let arch = NSBezierPath()
arch.move(to: NSPoint(x: -210, y: -32))
arch.curve(to: NSPoint(x: 210, y: -32),
           controlPoint1: NSPoint(x: -210, y: -312),
           controlPoint2: NSPoint(x: 210, y: -312))
arch.line(to: NSPoint(x: 210, y: 180))
arch.curve(to: NSPoint(x: 148, y: 242),
           controlPoint1: NSPoint(x: 210, y: 215),
           controlPoint2: NSPoint(x: 183, y: 242))
arch.line(to: NSPoint(x: -148, y: 242))
arch.curve(to: NSPoint(x: -210, y: 180),
           controlPoint1: NSPoint(x: -183, y: 242),
           controlPoint2: NSPoint(x: -210, y: 215))
arch.close()
color(0x8064f0).setFill()
arch.fill()
NSGraphicsContext.restoreGraphicsState()

NSGraphicsContext.saveGraphicsState()
NSBezierPath(roundedRect: NSRect(x: 68, y: 54, width: 58, height: 58),
             xRadius: 15, yRadius: 15).addClip()
image("assets/site/icon.png", in: NSRect(x: 68, y: 54, width: 58, height: 58))
NSGraphicsContext.restoreGraphicsState()
text("artbox", x: 141, y: 59, size: 37, weight: .heavy, tracking: -1.7)

text("For the art", x: 68, y: 164, size: 78, weight: .heavy, tracking: -3.5)
text("you can’t", x: 68, y: 247, size: 78, weight: .heavy, tracking: -3.5)
text("part with.", x: 68, y: 330, size: 78, weight: .heavy, tracking: -3.5)
text("A home for your family’s creativity.", x: 70, y: 449, size: 24,
     foreground: color(0xf0ecff))
text("artbox.app", x: 70, y: 553, size: 23, weight: .semibold, tracking: -0.4)

NSGraphicsContext.saveGraphicsState()
let phoneTransform = NSAffineTransform()
phoneTransform.translateX(by: 977.5, yBy: 313)
phoneTransform.rotate(byDegrees: 7)
phoneTransform.concat()
let shadow = NSShadow()
shadow.shadowColor = color(0x22105b).withAlphaComponent(0.22)
shadow.shadowOffset = NSSize(width: 0, height: -15)
shadow.shadowBlurRadius = 21
shadow.set()
image("assets/site/gallery.webp", in: NSRect(x: -157.5, y: -280, width: 315, height: 560))
NSGraphicsContext.restoreGraphicsState()

NSGraphicsContext.restoreGraphicsState()
let output = URL(fileURLWithPath: "assets/site/artbox-social-v1.png")
try bitmap.representation(using: .png, properties: [:])!.write(to: output)
print("Rendered \(width) × \(height) social card: \(output.path)")

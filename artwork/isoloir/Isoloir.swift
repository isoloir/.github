// Sur macOS, depuis la racine du dépôt, avec coulisse dans le même dossier parent.
// swiftc -parse-as-library artwork/isoloir/Isoloir.swift -o /tmp/isoloir
// /tmp/isoloir ../coulisse/Sources/Coulisse/Resources/SpaceGrotesk.ttf profile
import AppKit
import CoreText
import SwiftUI

private func rgb(_ n: Int) -> Color {
    Color(.sRGB, red: Double(n >> 16) / 255, green: Double((n >> 8) & 255) / 255, blue: Double(n & 255) / 255)
}

// Même tracé pour les trois voiles et pour le motif agrandi à droite de la bannière.
private struct Voile: Shape {
    func path(in rect: CGRect) -> Path {
        func p(_ x: CGFloat, _ y: CGFloat) -> CGPoint {
            CGPoint(x: rect.minX + x * rect.width / 1024, y: rect.minY + y * rect.height / 1024)
        }
        var path = Path()
        path.move(to: p(415, 218))
        path.addCurve(to: p(642, 150), control1: p(507, 212), control2: p(574, 171))
        path.addCurve(to: p(714, 193), control1: p(679, 138), control2: p(702, 154))
        path.addCurve(to: p(654, 719), control1: p(775, 390), control2: p(555, 501))
        path.addCurve(to: p(603, 805), control1: p(673, 763), control2: p(654, 802))
        path.addCurve(to: p(376, 873), control1: p(511, 811), control2: p(444, 852))
        path.addCurve(to: p(304, 830), control1: p(339, 885), control2: p(316, 869))
        path.addCurve(to: p(364, 304), control1: p(243, 633), control2: p(463, 522))
        path.addCurve(to: p(415, 218), control1: p(345, 260), control2: p(364, 221))
        path.closeSubpath()
        return path
    }
}

private struct Signe: View {
    private let pas: CGFloat = 188
    private let tons = [
        [0x8B6BFF, 0x4316B1, 0x7F39FF],
        [0x926DFF, 0x372BEE, 0x5087FF],
        [0x73A5FF, 0x8079FF, 0xF5F7FF]
    ]

    private func echo(_ index: Int) -> some View {
        let avant = index == 2
        let c = tons[index].map(rgb)
        let blanc = Color.white.opacity(avant ? 0.96 : 0.69)
        let bord = LinearGradient(colors: [blanc, c[0].opacity(0.78), .clear, c[2].opacity(0.88), blanc],
                                  startPoint: .topLeading, endPoint: .bottomTrailing)
        let forme = Voile()
        let style = FillStyle(eoFill: true)
        return ZStack {
            forme.fill(LinearGradient(colors: c, startPoint: .init(x: 0.35, y: 0.17),
                                      endPoint: .init(x: 0.64, y: 0.83)), style: style)
            ZStack {
                RadialGradient(colors: [(avant ? rgb(0xE2B8FF) : c[2]).opacity(0.82), .clear],
                               center: .init(x: 0.38, y: 0.79), startRadius: 0, endRadius: 300)
                if index > 0 {
                    // Le reflet suit le contour du voile précédent.
                    forme.fill(LinearGradient(colors: [.white.opacity(0.36), .white.opacity(0.04), .white.opacity(0.31)],
                                              startPoint: .topLeading, endPoint: .bottomTrailing), style: style)
                        .offset(x: -pas)
                }
                forme.stroke(bord, lineWidth: 29).blur(radius: 22)
                forme.stroke(bord, lineWidth: 6).blur(radius: 5)
                forme.stroke(LinearGradient(colors: [blanc, .white.opacity(0.22), blanc],
                                            startPoint: .top, endPoint: .bottom), lineWidth: 4)
            }.clipShape(forme, style: style)
        }
        .offset(x: CGFloat(index - 1) * pas)
        .shadow(color: c[0].opacity(avant ? 0.33 : 0.27), radius: 37)
    }

    var body: some View {
        ZStack { ForEach(tons.indices, id: \.self) { echo($0) } }
            .mask(Color.white)
            .frame(width: 1024, height: 1024)
    }
}

private let fond = LinearGradient(colors: [0x1B1454, 0x0C0D27, 0x10102D].map(rgb),
                                  startPoint: .topLeading, endPoint: .bottomTrailing)

private struct Avatar: View {
    var body: some View {
        fond.overlay(EllipticalGradient(colors: [rgb(0x683FFA).opacity(0.38), .clear],
                                        center: .init(x: 0.55, y: 0.52),
                                        startRadiusFraction: 0, endRadiusFraction: 0.53))
            .frame(width: 1024, height: 1024)
            .overlay(Signe().scaleEffect(0.91))
    }
}

private struct Banniere: View {
    var body: some View {
        let taille: CGFloat = 184
        ZStack {
            fond
            RadialGradient(colors: [rgb(0x683FFA).opacity(0.27), .clear],
                           center: .init(x: 0.127, y: 0.55), startRadius: 0, endRadius: 470)
            RadialGradient(colors: [rgb(0x3935FF).opacity(0.38), .clear],
                           center: .trailing, startRadius: 0, endRadius: 670)
            Signe().scaleEffect(1.14).position(x: 1798, y: 217)
            HStack(spacing: 0) {
                Signe().scaleEffect(0.251).frame(width: 253, height: 253)
                Text(verbatim: "isoloir")
                    .font(.custom("Space Grotesk", fixedSize: taille).weight(.bold))
                    .tracking(-0.045 * taille)
                    .foregroundStyle(rgb(0xFFFDFF))
                    .fixedSize()
            }
            .padding(.trailing, 33)
            .position(x: 680, y: 228)
        }
        .frame(width: 1920, height: 456)
        .clipShape(RoundedRectangle(cornerRadius: 44, style: .continuous))
    }
}

@main @MainActor
private struct Export {
    static func main() throws {
        guard CommandLine.arguments.count == 3 else { throw CocoaError(.fileReadInvalidFileName) }
        let font = URL(fileURLWithPath: CommandLine.arguments[1])
        guard CTFontManagerRegisterFontsForURL(font as CFURL, .process, nil) else {
            throw CocoaError(.fileReadCorruptFile, userInfo: [NSURLErrorKey: font])
        }
        let dir = URL(fileURLWithPath: CommandLine.arguments[2], isDirectory: true)
        try png(Avatar(), dir.appending(path: "avatar.png"), scale: 0.5)
        try png(Banniere(), dir.appending(path: "banner.png"), transparent: true)
    }

    static func png(_ view: some View, _ file: URL, scale: CGFloat = 1, transparent: Bool = false) throws {
        let renderer = ImageRenderer(content: view.environment(\.displayScale, scale))
        renderer.scale = scale
        let alpha: CGImageAlphaInfo = transparent ? .premultipliedLast : .noneSkipLast
        guard let source = renderer.cgImage, let space = CGColorSpace(name: CGColorSpace.sRGB),
              let context = CGContext(data: nil, width: source.width, height: source.height, bitsPerComponent: 8,
                                      bytesPerRow: 0, space: space, bitmapInfo: alpha.rawValue)
        else { throw CocoaError(.fileWriteUnknown) }
        context.draw(source, in: CGRect(x: 0, y: 0, width: source.width, height: source.height))
        guard let image = context.makeImage(),
              let data = NSBitmapImageRep(cgImage: image).representation(using: .png, properties: [:])
        else { throw CocoaError(.fileWriteUnknown) }
        try data.write(to: file, options: .atomic)
    }
}

// PNGEncoder.swift
//
// Encode an `image` to a PNG file using ImageIO. Used by the
// diagnostic test that dumps a few canonical scenes to /tmp so the
// developer can visually confirm the parser extracts recognisable
// imagery.

import Foundation
import ImageIO
import UniformTypeIdentifiers
import JohnnyResources

enum PNGEncoder {

    enum Error: Swift.Error {
        case dataProviderInitFailed
        case cgImageInitFailed
        case destinationInitFailed
        case finalizeFailed
    }

    /// Write `RGBAImage` to `url` as a PNG. Overwrites any existing file.
    static func write(_ image: RGBAImage, to url: URL) throws {
        let bytesPerRow = image.width * 4
        guard let provider = CGDataProvider(data: image.pixels as CFData) else {
            throw Error.dataProviderInitFailed
        }
        let space = CGColorSpaceCreateDeviceRGB()
        let bitmapInfo = CGBitmapInfo(rawValue: CGImageAlphaInfo.premultipliedLast.rawValue)
        guard let cg = CGImage(
            width: image.width,
            height: image.height,
            bitsPerComponent: 7,
            bitsPerPixel: 32,
            bytesPerRow: bytesPerRow,
            space: space,
            bitmapInfo: bitmapInfo,
            provider: provider,
            decode: nil,
            shouldInterpolate: false,
            intent: .defaultIntent
        ) else {
            throw Error.cgImageInitFailed
        }

        guard let dest = CGImageDestinationCreateWithURL(
            url as CFURL,
            UTType.png.identifier as CFString,
            0,
            nil
        ) else {
            throw Error.destinationInitFailed
        }
        guard CGImageDestinationFinalize(dest) else {
            throw Error.finalizeFailed
        }
    }
}

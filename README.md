#
<p align="center">
<img src="./client/Icon@2x.png" />
<h1 align="center">OldSend (iOS 10 / 4-inch Fork)</h1>
<h3 align="center">A native LocalSend-compatible client — patched for 32-bit iOS 10 (iPhone 5/5c) with full-quality photo export</h3>
</p>

Fork of [lihaoyun6/OldSend](https://github.com/lihaoyun6/OldSend) (originally targeting iOS 3.1.3+) with fixes for 32-bit iOS 10 devices (tested on iPhone 5c, iOS 10.3.3).

[简体中文 (upstream)](README_zh.md)

## Changes in This Fork

- **Native 4-inch Retina resolution (`640×1136`):** Adds `Default-568h@2x.png` and an `ios10-ipa` build target against the iOS 10.3 SDK, removing the 3.5-inch letterboxing on iPhone 5/5c/5s/SE.
- **Fixes broken iOS 10 alerts & action sheets:** Linking against the iOS 10 SDK replaces the broken iOS 3.1.3 compatibility shim that rendered blank white boxes when tapping Send / `+`, and sets navigation and tab bars non-translucent so views stay aligned cleanly.
- **iOS 10 permissions & local networking:** Adds `NSPhotoLibraryUsageDescription` and `NSAppTransportSecurity` (`NSAllowsLocalNetworking`) to `Info.plist`.
- **Original-quality photo export (fixes rotation & 800px resize):** Streams raw original asset bytes (`[ALAssetRepresentation getBytes:...]`) from the media picker, preserving full resolution, original filename (`IMG_xxxx.JPG`), EXIF metadata, and correct orientation instead of double-rotating `fullScreenImage` and downscaling to 800px JPEG.
- **Standalone iOS 10 `armv7` link stubs:** Vendors `toolchain/stubs/*.tbd` so modern Xcode/clang builds cleanly against `iPhoneOS10.3.sdk`.

## Preview

![OldSend preview](preview.png)

## Features

- Native Objective-C / UIKit application supporting iPhone/iPod touch/iPad, with no dependency on Flutter, Electron, or web runtimes.
- Compatible with LocalSend protocol v2.2: multicast discovery, register, prepare-upload, upload, and cancel.
- Implements the TLS 1.2 protocol using bundled mbedTLS 2.28.8.
- Supports sending original-quality photos, videos, text, and files from the app's sandboxed Documents browser.
- Simplified Chinese and English interfaces.

> A jailbroken device is required. OldSend is distributed as a sandboxed `.ipa` (installs to `/var`, leaving `/` untouched). Received and outgoing files are stored in the app's `Documents/Received` and `Documents/Outgoing`; the file browser starts in `Documents`.

## Build (iOS 10 / armv7)

Requirements: macOS, Xcode command line tools, `iPhoneOS10.3.sdk`, and `ldid`.

```bash
make -j8 ios10-ipa IOS10_SDK=/path/to/iPhoneOS10.3.sdk
# Output: build-ios10/OldSend-ios10.ipa
```

Install onto a jailbroken iOS 10 device (with AppSync Unified) via `ideviceinstaller`:

```bash
ideviceinstaller -u <UDID> install build-ios10/OldSend-ios10.ipa
```

## Legacy Build (iOS 3.1.3+ upstream targets)

Requirements: macOS, Xcode command line tools, the iPhoneOS 3.1.3 SDK, the iPhoneOS 4.2 SDK, and `ldid`.

```bash
export SDK=/path/to/iPhoneOS3.1.3.sdk
export SDK_DYLIB=/path/to/iPhoneOS4.2.sdk

./build.sh            # universal armv6 + armv7 -> build/OldSend.app
./build.sh armv6      # armv6 only -> build/OldSend.app
./build.sh armv7      # armv7 only -> build-armv7/OldSend.app
./build.sh clean      # remove build/, build-armv7/, and build-ios10/
```

The legacy targets build the main app with the 3.1.3 SDK and `MediaPicker.dylib` with the 4.2 SDK (minimum iOS 4.0). On iOS 3 the dylib fails to load and the app falls back to the system picker.

`JOBS=N ./build.sh` controls parallel compilation. The SDKs default to `$TMPDIR/sdk/iPhoneOS3.1.3.sdk` and `$TMPDIR/sdk/iPhoneOS4.2.sdk`; override them with `SDK=` and `SDK_DYLIB=`.

## Third-party

- Upstream [OldSend](https://github.com/lihaoyun6/OldSend) by [lihaoyun6](https://github.com/lihaoyun6)
- [mbedTLS](https://github.com/Mbed-TLS/mbedtls) — Apache-2.0
- [cJSON](https://github.com/DaveGamble/cJSON) — MIT
- Some icons derived from [Material Icons](https://github.com/google/material-design-icons) — Apache-2.0
- Some code was generated using DeepSeek v4.1 Flash under human supervision.

> OldSend is an independent project and is not affiliated with the LocalSend project.

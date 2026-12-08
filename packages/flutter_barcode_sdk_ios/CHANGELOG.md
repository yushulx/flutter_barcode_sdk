## 1.0.7

* Updated the Dynamsoft Barcode Reader SDK from 11.6.4000 to 11.6.5000 on both
  integration paths (Swift Package Manager and CocoaPods), the newest release
  published to CocoaPods. 11.6.6000 is not on the pod trunk yet.

## 1.0.6

* Updated the Dynamsoft Barcode Reader SDK from 11.6.1000 to 11.6.4000 on both
  integration paths (Swift Package Manager and CocoaPods).

## 1.0.5

* **Fixed**: the Swift Package Manager manifest now depends on the
  `DynamsoftBarcodeReader` product of `barcode-reader-spm`.
  `DynamsoftBarcodeReaderBundle` is the CocoaPods pod name — and only an
  internal binary target inside the SPM package — so with Swift Package
  Manager enabled Xcode failed to resolve the package and `flutter build ios`
  aborted with `product 'DynamsoftBarcodeReaderBundle' ... not found in
  package 'barcode-reader-spm'`. CocoaPods integration was unaffected.

## 1.0.4

* **Fixed**: `decodeFile()` runs on a background queue instead of the main
  thread, so decoding no longer blocks the Dart UI.
* **Fixed**: decode replies are now delivered on the main (platform)
  thread, where `FlutterResult` must be invoked, and decode operations are
  serialized on a dedicated queue to avoid concurrent captures on the
  shared `CaptureVisionRouter`.

## 1.0.3

* Added Swift Package Manager support
  (`ios/flutter_barcode_sdk_ios/Package.swift`).
* Converted the plugin to Swift-only: removed the Objective-C forwarding
  layer and switched the plugin class to `SwiftFlutterBarcodeSdkPlugin`
  (SwiftPM does not support mixed-language targets).

## 1.0.2

* Fixed the generated Swift header import in `FlutterBarcodeSdkPlugin.m`
  (`flutter_barcode_sdk-Swift.h` -> `flutter_barcode_sdk_ios-Swift.h`),
  which broke iOS builds after the monorepo restructure.
* Example (iOS): fixed the app being killed on "Start Video Scan" by adding
  `NSMicrophoneUsageDescription` and setting `enableAudio: false`.

## 1.0.1

* Updated Dynamsoft Barcode Reader SDK to 11.6.1000.

## 1.0.0

* Initial release.
* Native implementation of `flutter_barcode_sdk` using the Dynamsoft
  Barcode Reader SDK via a MethodChannel.

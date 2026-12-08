## 1.1.4

* Updated the self-hosted `dynamsoft-barcode-reader-bundle` from 11.6.5000 to
  11.6.6000, now that the patch release is on npm. The static
  `CaptureVisionRouter.autoDispose()` is renamed `disposeWasm()` — the plugin
  never called it, so nothing breaks here — barcode results gain
  `isInverted`, and the camera gains `torchMode` / `setTorchMode()`.
  `EnumPresetTemplate` still has 17 entries.

## 1.1.3

* Resolve the self-hosted bundle's asset root and script URL against
  `document.baseURI` so the JS/WASM engine resources load correctly on nested
  `PathUrlStrategy` routes, deep links, and subpath deployments. No API
  changes.

## 1.1.2

* Updated the self-hosted `dynamsoft-barcode-reader-bundle` from 11.6.3200 to
  11.6.5000 (patch release: license no longer expires on long-lived pages,
  Camera Enhancer auto-flash and video-window resize fixes, third-party
  security updates; no API change).
## 1.1.1

* Updated the self-hosted `dynamsoft-barcode-reader-bundle` from 11.6.2000 to
  11.6.3200.

## 1.1.0

* Self-host the Dynamsoft Barcode Reader JS/WASM bundle as package assets:
  the plugin loads it automatically — no CDN `<script>` tag is needed in
  `index.html`. Apps that already load the JS SDK themselves keep working
  unchanged.
* `decodeImageBuffer()` now passes a copy of the pixel buffer to the
  engine, and decode errors surface through `errorCode`/`errorMsg`.

## 1.0.1

* Updated the JavaScript barcode SDK to 11.6.2000.

## 1.0.0

* Initial release.
* Web implementation of `flutter_barcode_sdk` using the Dynamsoft
  Barcode Reader JS SDK via `dart:js_interop`.
* Implements all methods of `BarcodeSdkPlatform` without a MethodChannel,
  performing barcode decoding directly in Dart through JS interop.

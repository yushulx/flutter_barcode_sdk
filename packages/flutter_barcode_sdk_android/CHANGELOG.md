## 1.0.4

* Updated the bundled Dynamsoft Barcode Reader SDK from 11.6.4000 to 11.6.5000,
  the newest release published to the Dynamsoft Maven repository. 11.6.6000 is
  not on Maven yet, so the mobile artifacts stay one patch behind the desktop
  and web packages.

## 1.0.3

* Updated the bundled Dynamsoft Barcode Reader SDK from 11.6.1000 to 11.6.4000.

## 1.0.2

* **Fixed**: `decodeFile()` runs on a background executor instead of the
  main thread, so decoding no longer blocks the Dart UI.

## 1.0.1

* Updated Dynamsoft Barcode Reader SDK to 11.6.1000.

## 1.0.0

* Initial release.
* Native implementation of `flutter_barcode_sdk` using the Dynamsoft
  Barcode Reader SDK via a MethodChannel.

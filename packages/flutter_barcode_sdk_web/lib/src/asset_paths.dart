/// Relative root directory of the self-hosted Dynamsoft Barcode Reader bundle
/// as served by Flutter's asset system.
///
/// The engine derives its versioned resource directories
/// (`dynamsoft-barcode-reader-bundle@<version>/dist/`) from this root,
/// mirroring the packaged npm layout.
const String assetRoot =
    'assets/packages/flutter_barcode_sdk_web/assets/dbr/';

/// Path to the Dynamsoft Barcode Reader JS bundle relative to [assetRoot].
const String bundleRelativePath =
    'dynamsoft-barcode-reader-bundle@11.6.6000/dist/dbr.bundle.js';

/// Resolves [assetRoot] against [baseUri] (typically `document.baseURI`) so
/// the SDK fetches its Web Worker, WASM, and model files relative to
/// `<base href>` rather than `window.location.href`.
String resolveAssetRoot(String baseUri) =>
    Uri.parse(baseUri).resolve(assetRoot).toString();

/// Resolves the Dynamsoft Barcode Reader JS bundle URL against [baseUri].
String resolveBundleUrl(String baseUri) =>
    '${resolveAssetRoot(baseUri)}$bundleRelativePath';

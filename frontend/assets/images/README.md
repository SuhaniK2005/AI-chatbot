# SAHARA Brand Assets

This folder holds SAHARA brand image assets.

## Sahara Logo

Drop the final logo file here as **`sahara_logo.png`** (PNG, ideally
512×512 or larger, transparent background). The app will pick it up
automatically via [SaharaLogo] in `lib/src/widgets/sahara_logo.dart`.

Until the final asset is provided, the app renders a vector placeholder
(red heart in a hand) so the splash and welcome screens look complete.

## Adding more assets

1. Place the file in this folder (e.g. `sahara_logo.png`,
   `splash_background.png`).
2. Reference it from Dart via `AssetImage('assets/images/<filename>')` or
   `Image.asset('assets/images/<filename>')`.
3. The `pubspec.yaml` already declares the `assets/images/` folder, so
   no further configuration is required.

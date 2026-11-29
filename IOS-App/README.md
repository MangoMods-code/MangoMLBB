# iPhone module

See the root README for build requirements, supported input version, and packaging.

    bash iOS-App/build.sh --clean
    python3 iOS-App/tools/package_ipa.py --help

The build produces an ARM64 dynamic library and its resource bundle. It does not
install anything, launch the game, or use a personal signing identity.

Before device packaging, set your own bundleIdentifier in
Profiles/MLBBResearch.json and pass the same value as --bundle-id.

## Tuning helper

Validate Lancelot tuning without contacting a device:

    python3 iOS-App/tools/lancelot_tuning.py --dry-run

A transfer requires both your device and your own application identifier:

    python3 iOS-App/tools/lancelot_tuning.py \
      --device YOUR_DEVICE \
      --bundle-id YOUR_BUNDLE_ID

The helper transfers data only; it does not launch or reinstall the app.
The runtime applies tuning only while the combo is idle. Changing tuning does
not bypass independent native binding, match, geometry, or ownership checks.

## Data and privacy

Draft profiles retain build-specific public data and historical provenance
references. The original research captures are not bundled. To regenerate draft
data, supply your own sanitized input and matching proof files to tools/draft_meta.py.

Diagnostic file paths in the native code refer to files created locally by a
running build. Captured device logs and personal preferences are not shipped.
The official meta transport obtains its anonymous request key at runtime;
no personal account token or embedded signing secret is provided.

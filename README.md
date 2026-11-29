# Mobile Legends iOS Research

The ARM64 iPhone research module used by this project. This repository contains
the native Objective-C++ implementation, build profile, UI assets, and packaging
tools. It is not a standalone app and does not include the game client, a signed
IPA, an Apple certificate, a provisioning profile, or a developer account.

## Included functionality

- Compact floating controls and saved settings.
- Minimap and camera controls, enemy avatar/HP/cooldown displays, and objective HP.
- Retribution monitoring and the existing manual input priority safeguards.
- Hero/lane recommendations and official meta refresh.
- Local skin selection and build-gated native visual hooks.
- Lancelot/Gusion combo candidates, predictive aim, and input diagnostics.

These are source capabilities, not a claim that every feature works in live
gameplay. In particular, Gusion's complete native combo remains unresolved.
Build checks do not establish live gameplay correctness.

## Requirements

Use macOS with Xcode and its iPhoneOS SDK, plus Python 3. No developer certificate
or connected device is needed to compile the research library.

    bash iOS-App/build.sh --clean

Output is written to iOS-App/build/:

- MLBBResearch.dylib: the ARM64 iOS library, not signed with a developer identity.
- MLBBResearch.json: the build-specific runtime profile.
- MLBBResearchAssets/: the profiles and image resources loaded by the UI.

The source retains the existing iOS 16 minimum deployment target. Runtime image
hash, UUID, type, ownership, input, match-identity, and restore gates are retained.
The checked-in profile targets game build 2.2.16.12321; another game version is
not supported by simply renaming the profile.

## Personal configuration and packaging

The example bundle identifier is com.example.mlbb.research. Before building
for a device, change bundleIdentifier in iOS-App/Profiles/MLBBResearch.json
to your own separate identifier, and use that same identifier for packaging.
Keep credentials and device identifiers outside this repository.

For an app copy you are authorized to modify, the existing packaging tool takes
all personal signing inputs explicitly:

    python3 iOS-App/tools/package_ipa.py \
      --app APP_PATH \
      --output NEW_OUTPUT_DIRECTORY \
      --profile PROVISIONING_PROFILE_PATH \
      --identity SIGNING_IDENTITY \
      --bundle-id YOUR_BUNDLE_ID \
      --module iOS-App/build/MLBBResearch.dylib

The output directory must not exist. The tool copies the input app, requires
the supported unencrypted input image hashes, embeds the module/resources,
and signs the copy using the credentials supplied by its caller. It does not
download, decrypt, or install the game. The profile's bundle identifier must
match --bundle-id.

The optional --skin-hooks, --aim-hooks, and --input-trace-hooks flags enable
the existing same-build patch paths. They are explicit options, not automatically
applied by the source build. Do not bypass the image or ABI checks.

## Layout

- iOS-App/Sources/: native runtime, rendering, UI, policies, and ARM64 gates.
- iOS-App/Profiles/: build identity, tuning, names, and draft data.
- iOS-App/Assets/: the image resources used by this module.
- iOS-App/tools/: packaging, native patch checks, meta import, and tuning helpers.

No host hero simulator, device test automation, captured runtime data, private
working notes, or previous Git history is included. The GitHub workflow compiles
the native module without a connected phone or personal signing inputs.

The project is independent and is not affiliated with the game's publisher.
Game names and artwork belong to their respective owners. No license grant for
third-party material is implied; no new project license has been selected.

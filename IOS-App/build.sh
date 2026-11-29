#!/bin/bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
SDK="$(xcrun --sdk iphoneos --show-sdk-path)"
if [ "${1:-}" = "--clean" ]; then
  rm -rf "$ROOT/build"
elif [ "$#" -gt 0 ]; then
  echo "usage: $0 [--clean]" >&2
  exit 2
fi
mkdir -p "$ROOT/build"
xcrun --sdk iphoneos clang++ -std=c++17 -dynamiclib -arch arm64 \
  -isysroot "$SDK" -miphoneos-version-min=16.0 -fobjc-arc -fblocks \
  -Wall -Wextra -Werror -Wno-deprecated-declarations -O2 \
  -framework UIKit -framework Foundation -framework CoreGraphics -framework QuartzCore \
  -install_name @rpath/MLBBResearch.dylib \
  "$ROOT/Sources/MLBBResearch.mm" "$ROOT/Sources/AvatarCanvas.mm" "$ROOT/Sources/ObjectiveCanvas.mm" "$ROOT/Sources/DraftMetaTransport.mm" "$ROOT/Sources/SkinResolverGates.S" "$ROOT/Sources/PredictiveAimGates.S" "$ROOT/Sources/InputTraceGates.S" -o "$ROOT/build/MLBBResearch.dylib"
cp "$ROOT/Profiles/MLBBResearch.json" "$ROOT/build/MLBBResearch.json"
mkdir -p "$ROOT/build/MLBBResearchAssets"
cp "$ROOT/Profiles/HeroNames.json" "$ROOT/build/MLBBResearchAssets/"
cp "$ROOT/Profiles/LancelotTuning.json" "$ROOT/build/MLBBResearchAssets/"
cp "$ROOT/Profiles/DraftHeroes.json" "$ROOT/build/MLBBResearchAssets/"
if [ -f "$ROOT/Profiles/DraftMeta.json" ]; then
  cp "$ROOT/Profiles/DraftMeta.json" "$ROOT/build/MLBBResearchAssets/"
fi
cp "$ROOT/Profiles/DraftHeroMapping.json" "$ROOT/build/MLBBResearchAssets/"
cp "$ROOT/Assets/portraits/"HeroHead*.png "$ROOT/build/MLBBResearchAssets/"
cp "$ROOT/Assets/objectives/lord-reference.png" "$ROOT/build/MLBBResearchAssets/"
file "$ROOT/build/MLBBResearch.dylib"

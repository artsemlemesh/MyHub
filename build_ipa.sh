#!/bin/zsh
# Builds an unsigned MyHub.ipa for SideStore / LiveContainer (they re-sign it).
set -euo pipefail
cd "$(dirname "$0")"

xcodegen generate
rm -rf build Payload MyHub.ipa
xcodebuild -project MyHub.xcodeproj -scheme MyHub -configuration Release \
  -sdk iphoneos -derivedDataPath build \
  CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO CODE_SIGN_IDENTITY="" \
  build | tail -5

mkdir Payload
cp -R build/Build/Products/Release-iphoneos/MyHub.app Payload/
zip -qr MyHub.ipa Payload
rm -rf Payload
echo "Done: $(pwd)/MyHub.ipa"

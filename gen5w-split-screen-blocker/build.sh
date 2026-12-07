#!/bin/sh
# Builds Split Screen Blocker into out/: the HMG-API version (the hooks, the signed mod zip and its USB
# zips) and the NEMESIS-only version (its package and USB zip, from nemesis/).
#
# Needs a JDK (javac --release 8), and these environment variables:
#   ANDROID_JAR    android.jar for API 19 (Android 4.4)
#   BUILD_TOOLS    an Android build-tools folder (d8)
#   HMGAPI_CP      classpath holding hmgapi.engine.Signing (HMG-API's mod SDK)
#   MOD_KEY        the mod's HMG-API author key
#   MKNEMESISMOD   HMG-API's tools/mknemesismod.sh (optional: the NEMESIS zips)
# Keys never go in this repository.
set -eu
cd "$(dirname "$0")"
: "${ANDROID_JAR:?}" "${BUILD_TOOLS:?}" "${HMGAPI_CP:?}" "${MOD_KEY:?}"
ID=gen5w-split-screen-blocker
V=$(sed -n 's/.*"version": *"\([^"]*\)".*/\1/p' mod.json | head -1)
B=out/build
rm -rf out && mkdir -p $B/stubs $B/hooks $B/dex $B/mod $B/usb/HMGAPI/updates

# hooks.jar: runs inside the car's split-screen app; compiled against stubs of HMG-API's hook API
javac --release 8 -Xlint:-options -encoding UTF-8 -nowarn -cp "$ANDROID_JAR" -d $B/stubs $(find tools/stubs -name '*.java')
javac --release 8 -Xlint:-options -encoding UTF-8 -nowarn -cp "$ANDROID_JAR:$B/stubs" -d $B/hooks $(find src -name '*.java')
(cd $B/stubs && jar cf ../stubs.jar .) && (cd $B/hooks && jar cf ../hooks-classes.jar .)
"$BUILD_TOOLS/d8" --release --min-api 19 --lib "$ANDROID_JAR" --classpath $B/stubs.jar --output $B/mod/hooks.jar $B/hooks-classes.jar

# signed mod zip, fixed timestamps so the same sources give the same bytes
cp mod.json $B/mod/
java -cp "$HMGAPI_CP" hmgapi.engine.Signing sign $B/mod "$MOD_KEY"
(cd $B/mod && find . -exec touch -d '2026-01-01 00:00:00' {} + && \
    zip -X -q ../../$ID-v$V.zip META-HMGAPI/manifest.json META-HMGAPI/signature hooks.jar mod.json)

cp out/$ID-v$V.zip $B/usb/HMGAPI/updates/
(cd $B/usb && zip -r -q ../../$ID-v$V-hmgapi-usb.zip HMGAPI)
if [ -n "${MKNEMESISMOD:-}" ]; then
    sh "$MKNEMESISMOD" "$PWD/out/$ID-v$V.zip" "$PWD/$B/nemesis" >/dev/null
    mv $B/nemesis/*-nemesis.zip out/$ID-v$V-hmgapi-nemesis-usb.zip
    mv $B/nemesis/*-nemesis-package.zip out/$ID-v$V-hmgapi-nemesis-package.zip
    # the NEMESIS Store's icon, on the NEMESIS package only (HMG-API's tool adds none)
    sh tools/nemesis-favicon.sh out/$ID-v$V-hmgapi-nemesis-package.zip nemesis/icon.png out/$ID-v$V-hmgapi-nemesis-usb.zip
fi
# NEMESIS-only: a LivePatch package (nemesis/porter, made by nemesis/patch.py), no HMG-API
N=$B/nemesis-only/pkg && mkdir -p $N/files $B/nemesis-only/usb/packages
cp -r nemesis/porter $N/files/porter
cp nemesis/icon.png $N/icon.png   # favicon: the Store, My Packages and Package Manager
sed "s/@VERSION@/$V/g" nemesis/NEMESIS.data.in > $N/NEMESIS.data
(cd $N && find . -exec touch -d '2026-01-01 00:00:00' {} + && find . -type f | sed 's#^\./##' | LC_ALL=C sort | zip -X -q ../../../$ID-v$V-nemesis-only-package.zip -@)
cp out/$ID-v$V-nemesis-only-package.zip $B/nemesis-only/usb/packages/deflight.split-screen-blocker.zip
printf '[nemesis]\nversion=1.0\ntype=install\npath=packages/deflight.split-screen-blocker.zip\n' > $B/nemesis-only/usb/NEMESIS.data
(cd $B/nemesis-only/usb && find . -exec touch -d '2026-01-01 00:00:00' {} + && zip -X -q -r ../../../$ID-v$V-nemesis-only-usb.zip NEMESIS.data packages)

# the release: not the HMG-API version's NEMESIS zips (those are for the NEMESIS Store)
(cd out && sha256sum $(ls $ID-v$V*.zip | grep -v -- -hmgapi-nemesis-) > SHA256SUMS && cat SHA256SUMS)

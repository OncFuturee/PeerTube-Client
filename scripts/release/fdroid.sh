#!/bin/bash

version_line=$(grep -oP 'version: \K[0-9]+\.[0-9]+\.[0-9]+\+[0-9]+' pubspec.yaml)
version=$(echo "$version_line" | cut -d'+' -f1)
build_number=$(echo "$version_line" | cut -d'+' -f2)

cd ../fdroiddata             

git checkout master
git fetch -v upstream
git merge upstream/master
git push
git checkout -b peertube-v$version

METADATA_FILE="metadata/org.framasoft.peertube.yml"

NEW_BUILD=$(cat <<EOF
  - versionName: $version
    versionCode: $build_number
    commit: v$version
    submodules: true
    sudo:
      - mkdir -p /builds/framasoft/peertube
      - chown -R vagrant /builds
    output: build/app/outputs/flutter-apk/app-stable-release.apk
    rm:
      - ios
    prebuild:
      - pushd submodules/flutter
      - flutterCommit=\$(git rev-parse HEAD)
      - git checkout stable
      - git reset --hard \$flutterCommit
      - popd
      - export repo=/builds/framasoft/peertube/mobile-application
      - cd ..
      - mv org.framasoft.peertube \$repo
      - pushd \$repo
      - export PUB_CACHE=\$(pwd)/.pub-cache
      - submodules/flutter/bin/flutter config --no-analytics
      - submodules/flutter/bin/flutter pub get
      - sed -i -e 's/-Wl,/-Wl,--build-id=none,/' .pub-cache/hosted/pub.dev/jni-*/src/CMakeLists.txt
      - submodules/flutter/bin/flutter pub run build_runner build --delete-conflicting-outputs
      - popd
      - mv \$repo org.framasoft.peertube
    scanignore:
      - submodules/flutter/bin/cache
    scandelete:
      - submodules/flutter
      - .pub-cache
    build:
      - export repo=/builds/framasoft/peertube/mobile-application
      - cd ..
      - mv org.framasoft.peertube \$repo
      - pushd \$repo
      - export PUB_CACHE=\$(pwd)/.pub-cache
      - submodules/flutter/bin/flutter build apk --release --dart-define-from-file=env-stable.json
        --flavor=stable --dart-define=buildType=fdroid
      - popd
      - mv \$repo org.framasoft.peertube
EOF
)

TEMP_FILE=$(mktemp)

awk -v new_build="$NEW_BUILD" '
/^AllowedAPKSigningKeys:/ {
    print new_build "\n"
}
{ print }
' "$METADATA_FILE" > "$TEMP_FILE"

sed -i "s/^CurrentVersion:.*/CurrentVersion: $version/" "$TEMP_FILE"
sed -i "s/^CurrentVersionCode:.*/CurrentVersionCode: $build_number/" "$TEMP_FILE"

mv "$TEMP_FILE" "$METADATA_FILE"

echo "$METADATA_FILE updated successfully."

git add "$METADATA_FILE"
git commit -m "Update PeerTube to $version ($build_number)"
git push --set-upstream origin peertube-v$version

echo "Go to https://gitlab.com/framasoft/fdroiddata/-/tree/peertube-v$version to create a merge request."
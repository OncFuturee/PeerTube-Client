## Pre release 
- [ ] Upgrade flutter
```sh
flutter upgrade
```

- [ ] Upgrade dependancies
```sh
flutter pub upgrade --major-versions
```
- [ ] Test on iOS

- [ ] Prepare a changelog in a md file

## Release 
- [ ] Run bump_version.sh
```sh
./scripts/release/bump_version.sh --major|--minor|--patch
```

- [ ] Run fdroid.sh
```sh
./scripts/release/fdroid.sh
```
While CI is running build aab for Google Play
- [ ] Build aab
```sh
dart run build_runner build --delete-conflicting-outputs &&
flutter build aab \
  --release \
  --dart-define-from-file=env-stable.json \
  --flavor=stable \
  --dart-define=sentryDSN=$PEERTUBE_SENTRY_DSN \
  --dart-define=buildType=playstore
```
- [ ] Check CI FDroid

- [ ] Create MR Fdroid with the template 
```md
## Required
* [x] The app complies with the [inclusion criteria](https://f-droid.org/docs/Inclusion_Policy)
* [x] All related [fdroiddata](https://gitlab.com/fdroid/fdroiddata/issues) and [RFP issues](https://gitlab.com/fdroid/rfp/issues) have been referenced in this merge request
* [x] Builds with `fdroid build`

## Strongly Recommended
* [x] The upstream app source code repo contains the app metadata _(summary/description/images/changelog/etc)_ in a [Fastlane](https://gitlab.com/snippets/1895688) or [Triple-T](https://gitlab.com/snippets/1901490) folder structure
* [x] Releases are tagged

## Suggested
* [x] External repos are added as git submodules instead of srclibs 
* [ ] Multiple apks for native code 
```
- [ ] Release on Framagit
- [ ] Build IPA
```sh
dart run build_runner build --delete-conflicting-outputs &&
flutter build ipa --release --flavor stable --export-options-plist export_options.plist --dart-define-from-file=env-stable.json --dart-define=sentryDSN=$PEERTUBE_SENTRY_DSN --dart-define=buildType=appstore
```
- [ ] Release on AppStore Connect
```sh
xcrun altool --upload-app --type ios -f build/ios/ipa/*.ipa --apiKey $APPLE_API_KEY_ID --apiIssuer $APPLE_API_ISSUER_ID
```
- [ ] Release on Google Console
Get `aab` file
```sh
nautilus build/app/outputs/bundle/stableRelease
```
Get formated changelog
```sh
./scripts/release/google_play_changelog.sh
```
- [ ] Update APK link on dolomon
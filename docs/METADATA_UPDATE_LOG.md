# Metadata Update Log

This file records upstream comparison results for metadata updates. Keep entries concise, command-based, and reviewable so future updates do not need to rediscover the same baseline.

Metadata-only updates should ship as patch releases. Use a minor release only when the update also adds public API, new modules, or additive behavior beyond metadata freshness.

## 2026-12-17: Google libphonenumber v9.0.46

### Scope

- Updated the metadata baseline from `v9.0.45` to `v9.0.46` (`15ae408750dccae67aad8a4ecae13a014da7d3d2`).
- Updated main phone-number data for `AT`, `BL`, `BR`, `DE`, `GP`, `IM`, `IR`, `MC`, `MF`, `NO`, `PK`, `TR`, and `TW`. Short-number data is identical to the previous baseline. Testing metadata adds `CL` (country code 56).
- Carrier data contains 32,422 prefix rows (up from 32,402) across 10 locales and 107 mobile-portable regions. The row changes are all English entries under `33`, `44`, `60`, and `972`.
- Timezone data contains 3,241 prefix rows (up from 3,240) and 285 unique timezone IDs. The new row maps `617459978` to `Australia/Brisbane`.
- Regenerated 34 geocoding databases. The English database changes `617459978` from Goondiwindi to Toowoomba. The other 33 databases produced identical SQL dumps and retain their committed bytes.
- Aligned all four Xcode projects and 13 podspecs to patch version `2.1.8`.

### Upstream Logic And Resource Comparison

- Compared the two tags and found 14 tracked changes: the JavaScript as-you-type formatter, phone-number utility, their tests, and generated metadata; `PhoneNumberMetadata.xml` and `PhoneNumberMetadataForTesting.xml`; four English carrier resources; `resources/geocoding/en/61.txt`; and the timezone map.
- Ported the empty-template fix from [google/libphonenumber#4124](https://github.com/google/libphonenumber/pull/4124) to `NBAsYouTypeFormatter`, with `testAYTFAndRememberPositionAfterLateIddExtraction`. The new test depends on the `CL` testing metadata and failed before the fix. The phone-number utility change is the `isAlphaNumber` length bound already shipped in `2.1.7`.
- The comparison from `v9.0.46` to Google `master` (`48eba20d8b96`) found zero tracked changes.
- Scheduled [Upstream Drift run `49960408507`](https://github.com/iziz/libPhoneNumber-iOS/actions/runs/49960408507) failed only its Google master parity job, which reported the missing formatter test. `v9.0.46` was tagged after that run.

### Validation

- `swift scripts/updateMetadata.swift v9.0.46 --dry-run` and `swift scripts/updateMetadata.swift v9.0.46` passed. The update's freshness check reported the metadata up to date.
- `swift scripts/checkMetadataFreshness.swift --fail-on-update` also passed using the baseline from this log.
- Test parity passed against both `v9.0.46` and `master` with 178 upstream tests and 186 local tests. API parity passed against both refs with 66 upstream methods and 93 local selectors.
- Decoded the embedded phone-number and short-number data and the testing archive, and verified that they match the generated JSON and the declared expanded lengths of 352,742, 156,531, and 34,826 bytes.
- SQLite integrity checks passed for the carrier, timezone, and all 34 geocoding databases. The carrier and timezone bundles record `upstream_ref` `v9.0.46`.
- `swift scripts/updateProjectVersions.swift 2.1.8` passed, including its version consistency check.
- `swift test` passed under the default and Korean locales, each with 236 XCTest cases and 43 Swift Testing tests. `swift build -c release` passed.
- `swift scripts/testXcodeSchemes.swift` passed on the iPhone 17 Pro simulator with iOS 26.0. The core, geocoding, and short-number schemes passed 154, 20, and 32 tests, respectively.
- All 13 CocoaPods specifications passed `pod lib lint --allow-warnings`. `git diff --check` passed.

## 2026-12-11: Google libphonenumber v9.0.45

### Scope

- Updated the metadata baseline from `v9.0.44` to `v9.0.45` (`d83a966ea2ce860babec9da1693a0aa822f9f441`).
- Updated main phone-number data for `AR`, `CR`, `DO`, `DZ`, `GE`, `GY`, `HN`, `IE`, and `MR`. Short-number data changed for `CR`. Testing metadata is identical to the previous baseline.
- Carrier data contains 32,402 prefix rows (up from 32,379) across 10 locales and 107 mobile-portable regions. The row changes are all English entries under `1809`, `222`, `31`, `592`, `972`, and `995`. The timezone bundle records the new upstream ref and retains its 3,240 prefix rows and 285 unique timezone IDs.
- Regenerated 34 geocoding databases. The English database adds the Honduras prefix `504275` (El Paraíso). The other 33 databases produced identical SQL dumps and retain their committed bytes.
- Aligned all four Xcode projects and 13 podspecs to patch version `2.1.6`.

### Upstream Logic And Resource Comparison

- Compared the two tags and found 11 tracked changes: the generated JavaScript phone-number and short-number metadata, `PhoneNumberMetadata.xml`, `ShortNumberMetadata.xml`, six English carrier resources, and `resources/geocoding/en/504.txt`. Tracked JavaScript implementation and test files did not change, so this update ports no logic.
- The comparison from `v9.0.45` to Google `master` (`7a77e5638a2a`) found zero tracked changes.
- Scheduled [Upstream Drift run `48458442478`](https://github.com/iziz/libPhoneNumber-iOS/actions/runs/48458442478) reported that `v9.0.45` was available: the metadata freshness job exited with code 2, while the source drift and Google master parity jobs passed.

### Validation

- `swift scripts/updateMetadata.swift v9.0.45 --dry-run` and `swift scripts/updateMetadata.swift v9.0.45` passed. The update's freshness check reported the metadata up to date.
- `swift scripts/checkMetadataFreshness.swift --fail-on-update` also passed using the baseline from this log.
- Test parity passed against both `v9.0.45` and `master` with 176 upstream tests and 184 local tests. API parity passed against both refs with 66 upstream methods and 93 local selectors.
- Decoded the embedded phone-number and short-number data and verified that they match the generated JSON and the declared expanded lengths of 352,053 and 156,531 bytes.
- SQLite integrity checks passed for the carrier, timezone, and all 34 geocoding databases. The carrier and timezone bundles record `upstream_ref` `v9.0.45`, and the timezone rows are identical to the previous bundle.
- `swift scripts/updateProjectVersions.swift 2.1.6` passed, including its version consistency check.
- `swift test` passed under the default and Korean locales, each with 234 XCTest cases and 43 Swift Testing tests. `swift build -c release` passed.
- `swift scripts/testXcodeSchemes.swift` passed on the iPhone 17 Pro simulator with iOS 26.0. The core, geocoding, and short-number schemes passed 152, 20, and 32 tests, respectively.
- All 13 CocoaPods specifications passed `pod lib lint --allow-warnings`. `git diff --check` passed.

## 2026-11-19: Google libphonenumber v9.0.44

### Scope

- Updated the metadata baseline from `v9.0.43` to `v9.0.44` (`2a2aee91ebd03897a1d3894692b3e553bff35944`).
- Updated main phone-number data for `BF`, `CN`, `DZ`, `EE`, `GY`, `HK`, `KR`, `NO`, `NZ`, `PA`, `PK`, `RU`, `SN`, and `YE`. Short-number data changed for `CR`, `KR`, `NZ`, and `TW`.
- Carrier data contains 32,379 prefix rows across 10 locales and 107 mobile-portable regions. The timezone bundle records the new upstream ref and retains its 3,240 prefix rows and 285 unique timezone IDs. Testing metadata is identical to the previous baseline.
- Regenerated 34 geocoding databases. The English database changes Burkina Faso and China entries, and the Chinese database changes China entries. The other databases retain their committed bytes after schema and row comparison.
- Aligned all four Xcode projects and 13 podspecs to patch version `2.1.5`.

### Upstream Logic And Resource Comparison

- Compared the two tags and found 20 tracked changes across JavaScript sources, tests, and generated metadata, XML metadata, and carrier and geocoding resources. The comparison from `v9.0.44` to Google `master` (`a82c3ec0ceaf`) found zero tracked changes.
- Ported the 10-zero cap from [google/libphonenumber#4098](https://github.com/google/libphonenumber/pull/4098) to the Objective-C national significant number helper, which short-number validation already uses. Added the two upstream test counterparts and removed the unused duplicate short-number helper.
- [Upstream Drift run `44445393395`](https://github.com/iziz/libPhoneNumber-iOS/actions/runs/44445393395) reported that `v9.0.44` was available and detected both missing Objective-C tests. The new core test reproduced the mismatch before the fix with 11 requested zeros.

### Validation

- The metadata updater completed both dry-run and checked-in generation for `v9.0.44`. The update's freshness check reported the metadata up to date.
- `swift scripts/checkMetadataFreshness.swift --fail-on-update` also passed using the baseline from this log.
- Test parity passed against both `v9.0.44` and `master` with 176 upstream tests and 184 local tests. API parity passed against both refs with 66 upstream methods and 93 local selectors.
- Decoded the embedded phone-number, short-number, and testing data and verified that they match the generated JSON and declared expanded lengths.
- SQLite integrity checks passed for the carrier, timezone, and all 34 geocoding databases. Carrier and timezone rows match the generators' review JSON, and both bundles record `upstream_ref` `v9.0.44`.
- `swift scripts/updateProjectVersions.swift 2.1.5` passed, including its version consistency check.
- Both leading-zero regression tests passed. `swift test` passed under the default and Korean locales, each with 234 XCTest cases and 43 Swift Testing tests. `swift build -c release` passed.
- `swift scripts/testXcodeSchemes.swift` passed on the iPhone 18 Pro simulator with iOS 27.0. The core, geocoding, and short-number schemes passed 152, 20, and 32 tests, respectively.
- All 13 CocoaPods specifications passed `pod lib lint --allow-warnings`. `git diff --check` passed.

## 2026-11-07: Google libphonenumber v9.0.43

### Scope

- Previous local metadata baseline: `v9.0.42`; new Google tag: `v9.0.43` (`86ea33cee5c22ab7e23b3de368e7cc7fa439a2b7`).
- Regenerated all metadata families. Main phone-number, carrier, and geocoding data changed; short-number and testing metadata are unchanged, and the timezone rows are byte-identical with only the recorded `upstream_ref` advancing.
- Main phone-number changes affect nine regions: `BJ`, `CN`, `DE`, `EC`, `ET`, `GE`, `LA`, `RO`, and `ZW`.
- Carrier data contains 32,255 prefix rows (up from 32,099) and 107 mobile-portable regions across 10 locales. Timezone data contains 3,240 prefix rows and 285 unique timezone IDs.
- The geocoding updater regenerated all 34 databases; only `en.db` and `zh.db` changed in content. `en.db` replaces 38 Zimbabwe (`263`) rows with 3 and drops the Australian prefix `61261069`; `zh.db` fixes three corrupted `86` descriptions (`861329598`, `861596511`, `861596512`). These match the upstream `resources/geocoding/en/263.txt`, `en/61.txt`, and `zh/86.txt` changes. The other 32 databases were regenerated with identical contents and were left at their committed bytes.
- Set all Xcode project and 13 podspec versions to `2.1.4`. This patch also carries the RFC3966 parsing fix below.

### Upstream Logic And Resource Comparison

- Compared tracked Google files from `v9.0.42` (`8d8d75272c35`) to `v9.0.43` (`86ea33cee5c2`): 18 files changed, covering generated JavaScript phone-number metadata, `PhoneNumberMetadata.xml`, 13 carrier resources, and three geocoding resources. Tracked JavaScript implementation and test files did not change between the tags.
- Google `master` (`981600cc587f`) is one implementation commit ahead of `v9.0.43`: [google/libphonenumber#4070](https://github.com/google/libphonenumber/pull/4070) rewrites `RFC3966_DOMAINLABEL_` and `RFC3966_TOPLABEL_` so each hyphen run must be followed by an alphanumeric, removing catastrophic backtracking, and adds `testParseRfc3966PhoneContextDomain`. Ported both to `NBPhoneNumberUtil.m` and `NBPhoneNumberUtilTest.m`. Before the fix, the ported test did not finish within a 120-second timeout; after it, the test passes in 7 ms.
- Scheduled [Upstream Drift run `42329942884`](https://github.com/iziz/libPhoneNumber-iOS/actions/runs/42329942884) detected both gaps: the metadata freshness job exited with code 2 for `v9.0.43`, and the Google master parity job failed on the missing `testParseRfc3966PhoneContextDomain`.
- Test parity covers 173 upstream JavaScript tests at `v9.0.43` and 174 at `master`, against 182 local Objective-C tests; API parity covers 66 upstream public prototype methods and 93 local selectors. All four checks passed.

### Validation

- `swift scripts/updateMetadata.swift v9.0.43 --dry-run` and `swift scripts/updateMetadata.swift v9.0.43` passed; the wrapper's freshness check reports `v9.0.43` up to date.
- `swift scripts/checkUpstreamSourceDrift.swift --current-ref v9.0.42 --upstream-ref v9.0.43 --output .build/release-2.1.4/source-drift` completed.
- `swift scripts/checkUpstreamTestParity.swift` and `swift scripts/checkUpstreamAPIParity.swift` passed with both `--upstream-ref v9.0.43` and `--upstream-ref master`.
- `swift scripts/checkUpstreamSourceDrift.swift --current-ref v9.0.43 --upstream-ref master --output .build/release-2.1.4/source-drift-master` reports only `phonenumberutil.js` and `phonenumberutil_test.js`, the change ported above.
- `swift scripts/updateProjectVersions.swift 2.1.4` and its version consistency check passed.
- Decompressed the generated Objective-C gzip array and verified it decodes to the generated JSON for 254 phone-number regions, with a declared expanded length of 351,979 bytes. Short-number output is unchanged.
- SQLite integrity checks passed for the carrier, timezone, `en`, and `zh` databases. Both the carrier and timezone databases record `upstream_ref` `v9.0.43`.
- `swift test --scratch-path .build/validation-2.1.4` and `LC_ALL=ko_KR.UTF-8 LANG=ko_KR.UTF-8 swift test --scratch-path .build/validation-2.1.4` passed, each with 232 XCTest cases and 43 Swift Testing tests.
- `swift build -c release --scratch-path .build/validation-2.1.4` passed.
- `swift scripts/testXcodeSchemes.swift --destination 'id=80FE1FB5-892C-4402-9CA1-64A11DF26E15'` passed on the iPhone 18 Pro / iOS 27.0 simulator: `libPhoneNumber` (151 tests), `libPhoneNumberGeocoding` (20), and `libPhoneNumberShortNumber` (31).
- `swift scripts/checkMetadataFreshness.swift --current-ref v9.0.43 --output .build/release-2.1.4/final-freshness --fail-on-update` passed.
- `git diff --check` passed.

## 2026-10-30: Google libphonenumber v9.0.42

### Scope

- Previous local metadata baseline: `v9.0.41`; new Google tag: `v9.0.42` (`8d8d75272c351b60b87163db5328e439c53a6b56`).
- Regenerated all metadata families. Main phone-number, short-number, carrier, and geocoding data changed; testing metadata is unchanged, and the timezone rows are byte-identical with only the recorded `upstream_ref` advancing.
- Main phone-number changes affect 21 regions: `AU`, `AX`, `BW`, `CC`, `CN`, `CO`, `CR`, `CV`, `CX`, `DK`, `ES`, `FI`, `GH`, `GY`, `IN`, `KE`, `KW`, `PG`, `PY`, `RU`, and `SH`. Short-number changes affect `BW` and `CO`.
- Carrier data contains 32,099 prefix rows (up from 31,065) and 107 mobile-portable regions, and adds a tenth locale, Kazakh (`kk`), from the new upstream `resources/carrier/kk/7.txt`. Timezone data contains 3,240 prefix rows and 285 unique timezone IDs.
- The geocoding updater regenerated all 34 databases; `en.db` and `zh.db` changed in the checked-in bundle, matching the upstream `resources/geocoding` changes for `233`, `267`, `86`, and `91`. The other 32 databases were regenerated with identical contents and were left at their committed bytes, so the release diff carries no SQLite page churn.
- Set all Xcode project and 13 podspec versions to `2.1.3` for this metadata-only patch.

### Upstream Logic And Resource Comparison

- Compared tracked Google files from `v9.0.41` (`b68df884d42d`) to `v9.0.42` (`8d8d75272c35`): 27 files changed, covering generated JavaScript phone-number and short-number metadata, their XML resources, 17 carrier resources including one new Kazakh file, and five geocoding resources.
- Tracked JavaScript implementation and test files did not change. Test parity covers 173 upstream JavaScript tests and 181 local Objective-C tests; API parity covers 66 upstream public prototype methods and 93 local selectors. Both checks passed.
- Scheduled [Upstream Drift run `40992725501`](https://github.com/iziz/libPhoneNumber-iOS/actions/runs/40992725501) detected the new tag. Its metadata freshness job exited with code 2 because an update was available; Google master parity and tracked source/resource drift jobs passed.

### Validation

- `swift scripts/updateMetadata.swift v9.0.42 --dry-run --output-root .build/metadata-update/v9.0.42-dry-run` passed.
- `swift scripts/checkUpstreamSourceDrift.swift --current-ref v9.0.41 --upstream-ref v9.0.42 --output .build/release-2.1.3/source-drift` completed.
- `swift scripts/checkUpstreamTestParity.swift --upstream-ref v9.0.42` and `swift scripts/checkUpstreamAPIParity.swift --upstream-ref v9.0.42` passed.
- `swift scripts/updateMetadata.swift v9.0.42 --output-root .build/metadata-update/v9.0.42` passed; its freshness check reports `v9.0.42` up to date.
- `swift scripts/updateProjectVersions.swift 2.1.3` and its version consistency check passed.
- Decompressed the generated Objective-C gzip arrays and verified they decode to the generated JSON for 254 phone-number and 241 short-number regions, with declared expanded lengths of 353,206 and 156,520 bytes.
- SQLite integrity checks passed for the carrier, timezone, `en`, and `zh` databases. Both the carrier and timezone databases record `upstream_ref` `v9.0.42`, and the timezone source digest is unchanged from `v9.0.41`.
- `swift test --scratch-path .build/validation-2.1.3` and `LC_ALL=ko_KR.UTF-8 LANG=ko_KR.UTF-8 swift test --scratch-path .build/validation-2.1.3` passed, each with 231 XCTest cases and 43 Swift Testing tests.
- `swift build -c release --scratch-path .build/validation-2.1.3` passed.
- `swift scripts/testXcodeSchemes.swift --destination 'id=80FE1FB5-892C-4402-9CA1-64A11DF26E15' --derived-data-root /tmp/libphone-2.1.3-xcode` passed on the iPhone 18 Pro / iOS 27.0 simulator: `libPhoneNumber` (150 tests), `libPhoneNumberGeocoding` (20), and `libPhoneNumberShortNumber` (31).
- `swift scripts/checkUpstreamSourceDrift.swift --current-ref v9.0.42 --upstream-ref master --output .build/release-2.1.3/source-drift-master` found zero tracked source or resource changes at Google master `1ae0d623301b`.
- `swift scripts/checkMetadataFreshness.swift --current-ref v9.0.42 --output .build/release-2.1.3/final-freshness --fail-on-update` passed.
- `LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8 swift scripts/publishPodspecs.swift --lint` passed for all 13 podspecs in dependency order.
- `git diff --check` passed; the release diff contains only generated metadata, version alignment, and release documentation.

## 2026-10-08: Google libphonenumber v9.0.41

### Scope

- Previous local metadata baseline: `v9.0.40`; new Google tag: `v9.0.41` (`b68df884d42d5e9860fc1956a99ce6afae361100`).
- Regenerated all metadata families. Main phone-number, short-number, carrier, and timezone data changed; testing and all 34 geocoding databases are unchanged.
- Main phone-number changes affect `CN`, `IR`, `NG`, and `US`; short-number changes affect `CN`.
- Carrier data contains 31,065 prefix rows and 107 mobile-portable regions. Timezone data contains 3,240 prefix rows and 285 unique timezone IDs.
- Set all Xcode project and 13 podspec versions to `2.1.2` for this metadata-only patch.

### Upstream Logic And Resource Comparison

- Compared tracked Google files from `v9.0.40` (`9d77a67180fc`) to `v9.0.41` (`b68df884d42d`): 13 files changed, covering generated JavaScript phone-number and short-number metadata, their XML resources, eight carrier resources, and timezone map data.
- Tracked JavaScript implementation and test files did not change. Test parity covers 173 upstream JavaScript tests and 181 local Objective-C tests; API parity covers 66 upstream public prototype methods and 93 local selectors. Both checks passed.
- Scheduled [Upstream Drift run `37719977917`](https://github.com/iziz/libPhoneNumber-iOS/actions/runs/37719977917) detected the new tag. Its metadata freshness job exited with code 2 because an update was available; Google master parity and tracked source/resource drift jobs passed.

### Validation

- `swift scripts/updateMetadata.swift v9.0.41 --dry-run --output-root .build/metadata-update/v9.0.41-dry-run` passed.
- `swift scripts/checkUpstreamSourceDrift.swift --current-ref v9.0.40 --upstream-ref v9.0.41 --output .build/release-2.1.2/source-drift` completed.
- `swift scripts/checkUpstreamTestParity.swift --upstream-ref v9.0.41` and `swift scripts/checkUpstreamAPIParity.swift --upstream-ref v9.0.41` passed.
- `swift scripts/updateMetadata.swift v9.0.41 --output-root .build/metadata-update/v9.0.41` passed; its freshness check reports `v9.0.41` up to date.
- `swift scripts/updateProjectVersions.swift 2.1.2` and its version consistency check passed.
- Decompressed the generated Objective-C gzip arrays and verified they match the generated JSON, including declared expanded lengths. All 34 regenerated geocoding databases match the bundled SHA-256 digests.
- SQLite integrity checks passed for both carrier and timezone databases. Every bundled row matches the generated review JSON, and both databases record `upstream_ref` `v9.0.41`.
- `swift test --scratch-path .build/validation-2.1.2` and `LC_ALL=ko_KR.UTF-8 LANG=ko_KR.UTF-8 swift test --scratch-path .build/validation-2.1.2` passed, each with 229 XCTest tests and 43 Swift Testing tests.
- `swift build -c release --scratch-path .build/validation-2.1.2` passed.
- `swift scripts/testXcodeSchemes.swift --destination 'id=80FE1FB5-892C-4402-9CA1-64A11DF26E15' --derived-data-root /tmp/libphone-2.1.2-xcode` passed on the iPhone 18 Pro / iOS 27.0 simulator: `libPhoneNumber` (150 tests), `libPhoneNumberGeocoding` (20), and `libPhoneNumberShortNumber` (31).
- `swift scripts/checkUpstreamSourceDrift.swift --current-ref v9.0.41 --upstream-ref master --output .build/release-2.1.2/source-drift-master` found zero tracked source or resource changes at Google master `33be56643436`.
- `swift scripts/checkMetadataFreshness.swift --current-ref v9.0.41 --output .build/release-2.1.2/final-freshness --fail-on-update` passed.
- `LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8 swift scripts/publishPodspecs.swift --lint` passed for all 13 podspecs in dependency order.
- `git diff --check` passed; the release diff contains only generated metadata, version alignment, and release documentation.

## 2026-09-26: Google libphonenumber v9.0.40

### Scope

- Previous local metadata baseline: `v9.0.39`; new Google tag: `v9.0.40` (`9d77a67180fc7d342bf04da469968501317bbc91`).
- Regenerated main phone-number, carrier, geocoding, and timezone metadata; generated testing and short-number metadata are unchanged.
- Carrier data contains 31,061 prefix rows and 107 mobile-portable regions. Timezone data contains 3,291 prefix rows and 285 unique timezone IDs. The geocoding updater regenerated 34 databases; `en.db` changed in the checked-in bundle.
- Set the release version to `2.1.1` for this metadata-only patch.

### Upstream Logic And Resource Comparison

- Compared tracked Google files from `v9.0.39` (`670015c8aec4`) to `v9.0.40` (`9d77a67180fc`): 17 files changed. Changes are generated JavaScript phone-number metadata, phone-number XML, 12 carrier resources, two English geocoding resources, and timezone map data.
- Tracked JavaScript implementation and test files did not change. Test parity covers 173 upstream JavaScript tests and 181 local Objective-C tests; API parity covers 66 upstream public prototype methods and 93 local selectors. Both checks passed.
- Scheduled Upstream Drift run `36087389938` detected the new tag. Its metadata freshness job failed as designed; Google master parity and tracked source/resource drift jobs passed.

### Validation

- `swift scripts/updateMetadata.swift v9.0.40 --dry-run --output-root .build/metadata-update/v9.0.40-dry-run` passed.
- `swift scripts/checkUpstreamSourceDrift.swift --current-ref v9.0.39 --upstream-ref v9.0.40 --output .build/upstream-source-drift-v9.0.39-to-v9.0.40` completed.
- `swift scripts/checkUpstreamTestParity.swift --upstream-ref v9.0.40` and `swift scripts/checkUpstreamAPIParity.swift --upstream-ref v9.0.40` passed.
- `swift scripts/updateMetadata.swift v9.0.40 --output-root .build/metadata-update/v9.0.40` passed; its freshness check reports `v9.0.40` up to date.
- `swift scripts/updateProjectVersions.swift 2.1.1` and its version consistency check passed.
- The remaining test, build, Xcode, and podspec lint results are recorded in the release pull request.

## 2026-09-17: Google libphonenumber v9.0.39

### Scope

- The previous local metadata baseline was `v9.0.38`.
- Updated main phone-number metadata to `v9.0.39`; generated testing and short-number metadata were unchanged.
- Regenerated geocoding metadata from `v9.0.39`; only `en.db` changed.
- Regenerated carrier metadata from `v9.0.39`; the packed database has 31,056 prefix rows and 107 mobile portable regions.
- Regenerated timezone metadata from `v9.0.39`; the source remained unchanged at 3,290 prefix rows and 285 unique timezone IDs, while the bundle baseline ref advanced.
- Set the release version to `2.1.0` because the commits since `2.0.1` also add visionOS support and public Swift 6 concurrency APIs. These changes are documented in `CHANGELOG.md`.

### Upstream Logic And Resource Comparison

- Compared tracked Google files from `v9.0.38` (`796d807ebb61`) to `v9.0.39` (`670015c8aec4`). Nine files changed: generated JavaScript phone-number metadata, phone-number and short-number XML resources, five carrier resources, and one geocoding resource.
- Tracked JavaScript implementation, test, and public API files did not change. Upstream test and API parity checks passed, so no Objective-C logic or test port was needed for this update.
- Compared `v9.0.39` to Google `master` (`806ee32e8c8c`); zero tracked source or resource files differed.

### Validation

```bash
swift scripts/updateMetadata.swift v9.0.39 --dry-run --output-root .build/metadata-update/v9.0.39-dry-run
swift scripts/checkUpstreamSourceDrift.swift --current-ref v9.0.38 --upstream-ref v9.0.39 --output .build/upstream-source-drift-v9.0.38-to-v9.0.39
swift scripts/checkUpstreamTestParity.swift --upstream-ref v9.0.39
swift scripts/checkUpstreamAPIParity.swift --upstream-ref v9.0.39
swift scripts/updateMetadata.swift v9.0.39 --output-root .build/metadata-update/v9.0.39
swift scripts/updateProjectVersions.swift 2.1.0
swift scripts/checkVersionConsistency.swift
swift test --scratch-path .build/validation-2.0.2-default
LC_ALL=ko_KR.UTF-8 LANG=ko_KR.UTF-8 swift test --scratch-path .build/validation-2.0.2-ko
swift build -c release --scratch-path .build/validation-2.0.2-release
swift scripts/testXcodeSchemes.swift --destination 'id=04DC65D3-F0FF-465D-9CFB-2AC923C471FB' --derived-data-root /tmp/libphone-2.0.2-xcode
swift test --sanitize=thread --scratch-path .build/validation-2.1.0-tsan
swift scripts/checkUpstreamSourceDrift.swift --current-ref v9.0.39 --upstream-ref master --output .build/upstream-source-drift-v9.0.39-to-master
swift scripts/checkMetadataFreshness.swift --current-ref v9.0.39 --output .build/metadata-freshness-v9.0.39-final --fail-on-update
swift scripts/publishPodspecs.swift --lint
git diff --check
```

- Scheduled Upstream Drift run `35175467837` detected `v9.0.39`. Its metadata freshness job failed as intended for an available update; source drift and Google master parity jobs passed.
- The dry run and checked-in generation completed. All 34 generated geocoding databases matched the bundled databases by SHA-256.
- Upstream `v9.0.39` parity passed for 173 JavaScript tests and 66 public prototype methods against 181 local Objective-C tests and 93 selectors.
- Version consistency passed for `2.1.0`, and the final freshness check passed.
- SwiftPM tests passed in the default and Korean locales: 231 XCTest tests and 43 Swift Testing tests in each run. The release build and thread sanitizer test run passed.
- Xcode tests passed for `libPhoneNumber` (150), `libPhoneNumberGeocoding` (20), and `libPhoneNumberShortNumber` (31) on the iPhone 17 / iOS simulator.

## 2026-08-29: Google libphonenumber v9.0.38

### Scope

- Previous local main, testing, and short-number metadata matched Google libphonenumber `v9.0.37`.
- Updated main phone-number metadata to `v9.0.38`.
- Testing and short-number metadata were unchanged between `v9.0.37` and `v9.0.38`.
- Regenerated geocoding metadata from `v9.0.38`; `en.db`, `pt.db`, and `zh.db` changed.
- Regenerated carrier metadata from `v9.0.38`; packed metadata now has 31,046 prefix rows and 107 mobile portable regions.
- Regenerated timezone metadata from `v9.0.38`; source data remained unchanged at 3,290 prefix rows and 285 unique timezone IDs, while the bundle baseline ref advanced to `v9.0.38`.
- Updated project and podspec versions to `1.7.8`.
- Fixed the geocoding updater so using `--output` together with `--replace-bundle` updates both the review output and the checked-in bundle, and added regression coverage for that path.

### Upstream Logic And Resource Comparison

- Compared tracked Google source and resource paths from `v9.0.37` (`b232be1f0da1`) to `v9.0.38` (`796d807ebb61`).
- All 17 changed tracked files were phone-number, carrier, or geocoding metadata resources.
- The tracked JavaScript implementation, test, and public API files were unchanged, so no Objective-C logic or test port was required.
- A final comparison from `v9.0.38` to Google `master` (`4ad67e90c65e`) found zero tracked source or resource changes.

### Commands

```bash
swift scripts/updateMetadata.swift v9.0.38 --dry-run --output-root .build/metadata-update/v9.0.38-dry-run-codex
swift scripts/checkUpstreamSourceDrift.swift --current-ref v9.0.37 --upstream-ref v9.0.38 --output .build/upstream-source-drift-v9.0.37-to-v9.0.38-codex
swift scripts/checkUpstreamTestParity.swift --upstream-ref v9.0.38
swift scripts/checkUpstreamAPIParity.swift --upstream-ref v9.0.38
swift scripts/updateMetadata.swift v9.0.38 --output-root .build/metadata-update/v9.0.38-codex
swift scripts/updateProjectVersions.swift 1.7.8
swift scripts/updateMetadata.swift v9.0.38 --only geocoding --output-root .build/metadata-update/v9.0.38-codex --skip-freshness-check
swift scripts/checkVersionConsistency.swift
scripts/testGeocodingMetadataUpdater.sh
swift test --scratch-path .build/validation-1.7.8-default
LC_ALL=ko_KR.UTF-8 LANG=ko_KR.UTF-8 swift test --scratch-path .build/validation-1.7.8-ko
swift build -c release --scratch-path .build/validation-1.7.8-release
swift scripts/testXcodeSchemes.swift --destination 'id=C768167E-DCA0-42C0-A2C0-813F6189F418' --derived-data-root /tmp/libphonenumber-1.7.8-xcode
swift scripts/publishPodspecs.swift --lint
swift scripts/checkMetadataFreshness.swift --current-ref v9.0.38 --output .build/metadata-freshness-v9.0.38-final-codex --fail-on-update
swift scripts/checkUpstreamTestParity.swift --upstream-ref master
swift scripts/checkUpstreamAPIParity.swift --upstream-ref master
swift scripts/checkUpstreamSourceDrift.swift --current-ref v9.0.38 --upstream-ref master --output .build/upstream-source-drift-v9.0.38-to-master-codex
git diff --check
```

### Results

- Scheduled Upstream Drift run `33229406804` detected Google libphonenumber `v9.0.38` as the latest upstream tag; only the metadata freshness job failed, while source drift and Google master parity jobs passed.
- Main phone-number metadata changed; testing and short-number metadata were unchanged.
- Metadata generation resolved `v9.0.38` to peeled commit `796d807ebb61c56103c3c4f85b260870b29b312b`.
- Carrier metadata increased from 31,038 to 31,046 prefix rows and retained 107 mobile portable regions.
- Geocoding regeneration produced 34 databases from 224 source resources; `en.db`, `pt.db`, and `zh.db` changed.
- Timezone source data was unchanged; the regenerated database records `upstream_ref` `v9.0.38` with 3,290 prefix rows and 285 unique timezone IDs.
- Geocoding review output and all 34 checked-in bundle databases have matching SHA-256 digests after the updater fix.
- Upstream `v9.0.38` and Google `master` JS test parity passed with 173 upstream JS tests and 181 local Objective-C tests.
- Upstream `v9.0.38` and Google `master` JS API parity passed with 66 upstream public prototype methods and 93 local Objective-C public selectors.
- Google `master` source/resource drift check passed with zero changed tracked files after `v9.0.38`.
- Version consistency passed for `1.7.8`.
- Geocoding metadata updater regression test passed.
- SwiftPM tests passed in the default and Korean locales: 231 tests in each run.
- Release build passed.
- Xcode scheme tests passed for `libPhoneNumber`, `libPhoneNumberGeocoding`, and `libPhoneNumberShortNumber` on the iPhone 17 / iOS 26.5 simulator.
- All 13 podspecs passed dependency-aware CocoaPods lint.
- Final freshness check with `--fail-on-update` passed.
- Whitespace check passed.

## 2026-08-15: Google libphonenumber v9.0.37

### Scope

- Previous local main, testing, and short-number metadata matched Google libphonenumber `v9.0.36`.
- Updated main phone-number metadata to `v9.0.37`.
- Testing metadata was unchanged between `v9.0.36` and `v9.0.37`.
- Updated short-number metadata to `v9.0.37`.
- Regenerated geocoding metadata from `v9.0.37`; checked-in geocoding databases were unchanged.
- Regenerated carrier metadata from `v9.0.37`; packed metadata now has 31,038 prefix rows and 107 mobile portable regions.
- Regenerated timezone metadata from `v9.0.37`; packed metadata now has 3,290 prefix rows and 285 unique timezone IDs.
- Updated project and podspec versions to `1.7.7`.

### Upstream Logic And Resource Comparison

- Compared tracked Google source and resource paths from `v9.0.36` (`eba87f5b1f76`) to `v9.0.37` (`b232be1f0da1`).
- All 18 changed tracked files were phone-number, short-number, carrier, geocoding, or timezone metadata resources.
- The tracked JavaScript implementation, test, and public API files were unchanged, so no Objective-C logic or test port was required.
- A final comparison from `v9.0.37` to Google `master` (`17c9061a3af1`) found zero tracked source or resource changes.

### Commands

```bash
swift scripts/updateMetadata.swift v9.0.37 --dry-run --output-root .build/metadata-update/v9.0.37-dry-run-codex
swift scripts/checkUpstreamSourceDrift.swift --current-ref v9.0.36 --upstream-ref v9.0.37 --output .build/upstream-source-drift-v9.0.36-to-v9.0.37-codex
swift scripts/checkUpstreamTestParity.swift --upstream-ref v9.0.37
swift scripts/checkUpstreamAPIParity.swift --upstream-ref v9.0.37
swift scripts/updateMetadata.swift v9.0.37 --output-root .build/metadata-update/v9.0.37-codex
swift scripts/updateProjectVersions.swift 1.7.7
swift scripts/checkVersionConsistency.swift
scripts/testGeocodingMetadataUpdater.sh
swift test
LC_ALL=ko_KR.UTF-8 LANG=ko_KR.UTF-8 swift test
swift build -c release
swift scripts/testXcodeSchemes.swift --destination 'id=C768167E-DCA0-42C0-A2C0-813F6189F418' --derived-data-root /tmp/libphonenumber-1.7.7-xcode
swift scripts/publishPodspecs.swift --lint
swift scripts/checkMetadataFreshness.swift --current-ref v9.0.37 --output .build/metadata-freshness-v9.0.37-final-codex --fail-on-update
swift scripts/checkUpstreamTestParity.swift --upstream-ref master
swift scripts/checkUpstreamAPIParity.swift --upstream-ref master
swift scripts/checkUpstreamSourceDrift.swift --current-ref v9.0.37 --upstream-ref master --output .build/upstream-source-drift-v9.0.37-to-master-codex
git diff --check
```

### Results

- Scheduled Upstream Drift run `31860137368` detected Google libphonenumber `v9.0.37` as the latest upstream tag; only the metadata freshness job failed, while source drift and Google master parity jobs passed.
- Main phone-number and short-number metadata changed; testing metadata was unchanged.
- Metadata generation resolved `v9.0.37` to peeled commit `b232be1f0da1cc5399359b0c51a25cb3c0c76820`.
- Carrier metadata increased from 31,033 to 31,038 prefix rows and retained 107 mobile portable regions.
- Geocoding databases were unchanged after regeneration.
- Timezone metadata decreased from 3,295 to 3,290 prefix rows and from 286 to 285 unique timezone IDs.
- Upstream `v9.0.37` and Google `master` JS test parity passed with 173 upstream JS tests and 181 local Objective-C tests.
- Upstream `v9.0.37` and Google `master` JS API parity passed with 66 upstream public prototype methods and 93 local Objective-C public selectors.
- Google `master` source/resource drift check passed with zero changed tracked files after `v9.0.37`.
- Version consistency passed for `1.7.7`.
- Geocoding metadata updater smoke test passed.
- SwiftPM tests passed in the default and Korean locales: 231 tests in each run.
- Release build passed.
- Xcode scheme tests passed for `libPhoneNumber`, `libPhoneNumberGeocoding`, and `libPhoneNumberShortNumber` on the iPhone 17 / iOS 26.5 simulator.
- All 13 podspecs passed dependency-aware CocoaPods lint.
- Final freshness check with `--fail-on-update` passed.
- Whitespace check passed.

## 2026-08-04: Google libphonenumber v9.0.36

### Scope

- Previous local main, testing, and short-number metadata matched Google libphonenumber `v9.0.35`.
- Updated main phone-number metadata to `v9.0.36`.
- Testing metadata was unchanged between `v9.0.35` and `v9.0.36`.
- Updated short-number metadata to `v9.0.36`.
- Regenerated geocoding metadata from `v9.0.36`; checked-in geocoding databases were unchanged.
- Regenerated carrier metadata from `v9.0.36`; packed metadata remains at 31,033 prefix rows and 107 mobile portable regions while carrier assignments changed for country calling codes 47, 61, 212, 256, 298, 423, 972, and 995.
- Regenerated timezone metadata from `v9.0.36`; source data remained unchanged at 3,295 prefix rows and 286 unique timezone IDs, while the bundle baseline ref advanced to `v9.0.36`.
- Updated project and podspec versions to `1.7.6`.

### Upstream Logic And Resource Comparison

- Compared tracked Google source and resource paths from `v9.0.35` (`aa97ee8d2582`) to `v9.0.36` (`eba87f5b1f76`).
- All 12 changed tracked files were phone-number, short-number, or carrier metadata resources.
- The tracked JavaScript implementation, test, and public API files were unchanged, so no Objective-C logic or test port was required.
- A final comparison from `v9.0.36` to Google `master` (`2b03a9082e13`) found zero tracked source or resource changes.

### Commands

```bash
swift scripts/checkMetadataFreshness.swift --output .build/metadata-freshness-codex
swift scripts/updateMetadata.swift v9.0.36 --dry-run --output-root .build/metadata-update/v9.0.36-dry-run-codex
swift scripts/checkUpstreamSourceDrift.swift --current-ref v9.0.35 --upstream-ref v9.0.36 --output .build/upstream-source-drift-v9.0.35-to-v9.0.36-codex
swift scripts/checkUpstreamTestParity.swift --upstream-ref v9.0.36
swift scripts/checkUpstreamAPIParity.swift --upstream-ref v9.0.36
swift scripts/updateMetadata.swift v9.0.36 --output-root .build/metadata-update/v9.0.36-codex
swift scripts/updateProjectVersions.swift 1.7.6
swift scripts/checkVersionConsistency.swift
scripts/testGeocodingMetadataUpdater.sh
swift test
LC_ALL=ko_KR.UTF-8 LANG=ko_KR.UTF-8 swift test
swift build -c release
swift scripts/testXcodeSchemes.swift --destination 'id=C768167E-DCA0-42C0-A2C0-813F6189F418' --derived-data-root /tmp/libphonenumber-1.7.6-xcode
swift scripts/publishPodspecs.swift --lint
swift scripts/checkMetadataFreshness.swift --current-ref v9.0.36 --output .build/metadata-freshness-v9.0.36-final-codex --fail-on-update
swift scripts/checkUpstreamTestParity.swift --upstream-ref master
swift scripts/checkUpstreamAPIParity.swift --upstream-ref master
swift scripts/checkUpstreamSourceDrift.swift --current-ref v9.0.36 --upstream-ref master --output .build/upstream-source-drift-v9.0.36-to-master-codex
git diff --check
```

### Results

- Scheduled Upstream Drift run 102 detected Google libphonenumber `v9.0.36` as the latest upstream tag; only the metadata freshness job failed, while source drift and Google master parity jobs passed.
- Main phone-number and short-number metadata changed; testing metadata was unchanged.
- Metadata generation resolved `v9.0.36` to peeled commit `eba87f5b1f76960b6f704588370d5bd708065214`.
- Carrier metadata retained 31,033 prefix rows and 107 mobile portable regions with updated carrier assignments.
- Geocoding databases were unchanged after regeneration.
- Timezone source data was unchanged; the regenerated database records `upstream_ref` `v9.0.36` with 3,295 prefix rows.
- Upstream `v9.0.36` and Google `master` JS test parity passed with 173 upstream JS tests and 181 local Objective-C tests.
- Upstream `v9.0.36` and Google `master` JS API parity passed with 66 upstream public prototype methods and 93 local Objective-C public selectors.
- Google `master` source/resource drift check passed with zero changed tracked files after `v9.0.36`.
- Version consistency passed for `1.7.6`.
- Geocoding metadata updater smoke test passed.
- SwiftPM tests passed in the default and Korean locales: 231 tests in each run.
- Release build passed.
- Xcode scheme tests passed for `libPhoneNumber`, `libPhoneNumberGeocoding`, and `libPhoneNumberShortNumber` on the iPhone 17 / iOS 26.5 simulator.
- All 13 podspecs passed dependency-aware CocoaPods lint.
- Final freshness check with `--fail-on-update` passed.
- Whitespace check passed.

## 2026-07-17: Google libphonenumber v9.0.35

### Scope

- Previous local main, testing, and short-number metadata matched Google libphonenumber `v9.0.34`.
- Updated main phone-number metadata to `v9.0.35`.
- Testing metadata was unchanged between `v9.0.34` and `v9.0.35`.
- Updated short-number metadata to `v9.0.35`.
- Regenerated geocoding metadata from `v9.0.35`; checked-in geocoding databases were unchanged.
- Regenerated carrier metadata from `v9.0.35`; packed metadata now has 31,033 prefix rows and 107 mobile portable regions.
- Regenerated timezone metadata from `v9.0.35`; source data remained unchanged at 3,295 prefix rows and 286 unique timezone IDs, while the bundle baseline ref advanced to `v9.0.35`.
- Updated project and podspec versions to `1.7.5`.

### Upstream Logic And Resource Comparison

- Compared tracked Google source and resource paths from `v9.0.34` (`e6bd443a4d7a`) to `v9.0.35` (`aa97ee8d2582`).
- All 20 changed tracked files were phone-number, short-number, carrier, or geocoding metadata resources.
- The tracked JavaScript implementation, test, and public API files were unchanged, so no Objective-C logic or test port was required.
- A final comparison from `v9.0.35` to Google `master` (`f7e3e88c92b9`) found zero tracked source or resource changes.

### Commands

```bash
swift scripts/checkMetadataFreshness.swift --output .build/metadata-freshness
swift scripts/updateMetadata.swift v9.0.35 --dry-run --output-root .build/metadata-update/v9.0.35-dry-run
swift scripts/checkUpstreamSourceDrift.swift --current-ref v9.0.34 --upstream-ref v9.0.35 --output .build/upstream-source-drift-v9.0.34-to-v9.0.35
swift scripts/checkUpstreamTestParity.swift --upstream-ref v9.0.35
swift scripts/checkUpstreamAPIParity.swift --upstream-ref v9.0.35
swift scripts/updateMetadata.swift v9.0.35 --output-root .build/metadata-update/v9.0.35
swift scripts/updateProjectVersions.swift 1.7.5
swift scripts/checkVersionConsistency.swift
scripts/testGeocodingMetadataUpdater.sh
swift test
LC_ALL=ko_KR.UTF-8 LANG=ko_KR.UTF-8 swift test
swift build -c release
swift scripts/testXcodeSchemes.swift --destination 'id=C768167E-DCA0-42C0-A2C0-813F6189F418' --derived-data-root /tmp/libphonenumber-1.7.5-xcode
swift scripts/publishPodspecs.swift --lint
swift scripts/checkMetadataFreshness.swift --current-ref v9.0.35 --output .build/metadata-freshness-v9.0.35-final --fail-on-update
swift scripts/checkUpstreamTestParity.swift --upstream-ref master
swift scripts/checkUpstreamAPIParity.swift --upstream-ref master
swift scripts/checkUpstreamSourceDrift.swift --current-ref v9.0.35 --upstream-ref master --output .build/upstream-source-drift-v9.0.35-to-master
git diff --check
```

### Results

- Freshness check found Google libphonenumber `v9.0.35` as the latest upstream tag.
- Main phone-number and short-number metadata changed; testing metadata was unchanged.
- Metadata generation resolved `v9.0.35` to peeled commit `aa97ee8d2582a727e150104aea96dc0d79e186ef`.
- Carrier metadata changed to 31,033 prefix rows and 107 mobile portable regions.
- Geocoding databases were unchanged after regeneration.
- Timezone source data was unchanged; the regenerated database records `upstream_ref` `v9.0.35` with 3,295 prefix rows.
- Upstream `v9.0.35` and Google `master` JS test parity passed with 173 upstream JS tests and 181 local Objective-C tests.
- Upstream `v9.0.35` and Google `master` JS API parity passed with 66 upstream public prototype methods and 93 local Objective-C public selectors.
- Google `master` source/resource drift check passed with zero changed tracked files after `v9.0.35`.
- Version consistency passed for `1.7.5`.
- Geocoding metadata updater smoke test passed.
- SwiftPM tests passed in the default and Korean locales: 231 tests in each run.
- Release build passed.
- Xcode scheme tests passed for `libPhoneNumber`, `libPhoneNumberGeocoding`, and `libPhoneNumberShortNumber` on the iPhone 17 / iOS 26.5 simulator.
- All 13 podspecs passed dependency-aware CocoaPods lint.
- Final freshness check with `--fail-on-update` passed.
- Whitespace check passed.

## 2026-07-04: Google libphonenumber v9.0.34

### Scope

- Previous local main, testing, and short-number metadata matched Google libphonenumber `v9.0.33`.
- Updated main phone-number metadata to `v9.0.34`.
- Testing metadata was unchanged between `v9.0.33` and `v9.0.34`.
- Short-number metadata was unchanged between `v9.0.33` and `v9.0.34`.
- Regenerated geocoding metadata from `v9.0.34`; checked-in geocoding databases were unchanged.
- Regenerated carrier metadata from `v9.0.34`; packed metadata now has 31,019 prefix rows and 107 mobile portable regions.
- Regenerated timezone metadata from `v9.0.34`; packed metadata now has 3,295 prefix rows and 286 unique timezone IDs.
- Updated project and podspec versions to `1.7.4`.

### Commands

```bash
swift scripts/checkMetadataFreshness.swift --output .build/metadata-freshness
swift scripts/updateMetadata.swift v9.0.34 --dry-run --output-root .build/metadata-update/v9.0.34-dry-run
swift scripts/updateMetadata.swift v9.0.34 --output-root .build/metadata-update/v9.0.34
swift scripts/updateProjectVersions.swift 1.7.4
swift scripts/checkMetadataFreshness.swift --output .build/metadata-freshness --fail-on-update
swift scripts/checkUpstreamTestParity.swift --upstream-ref v9.0.34
swift scripts/checkUpstreamAPIParity.swift --upstream-ref v9.0.34
swift scripts/checkVersionConsistency.swift
swift scripts/checkUpstreamSourceDrift.swift --output .build/upstream-source-drift
scripts/testGeocodingMetadataUpdater.sh
swift test
LC_ALL=ko_KR.UTF-8 LANG=ko_KR.UTF-8 swift test
swift build -c release
swift scripts/publishPodspecs.swift --lint
swift scripts/testXcodeSchemes.swift --destination 'id=C768167E-DCA0-42C0-A2C0-813F6189F418'
git diff --check
```

### Results

- Freshness check found Google libphonenumber `v9.0.34` as the latest upstream tag.
- Main phone-number metadata changed.
- Testing metadata was unchanged.
- Short-number metadata was unchanged.
- Metadata update resolved `v9.0.34` to peeled commit `e6bd443a4d7a38662018a4f24c2265f944afd5fb` for raw metadata downloads.
- Carrier metadata changed to 31,019 prefix rows and 107 mobile portable regions.
- Timezone metadata source digest changed; row count increased to 3,295 and unique timezone IDs stayed at 286.
- Geocoding metadata was unchanged after regeneration.
- Freshness re-check with `--fail-on-update`: metadata is up to date.
- Upstream JS test parity: passed, 173 upstream JS tests and 181 local ObjC tests.
- Upstream JS API parity: passed, 66 upstream JS public prototype methods and 93 local ObjC public selectors.
- Version consistency: passed for `1.7.4`.
- Source/resource drift check: passed, 0 changed tracked files from Google `master`.
- Geocoding metadata updater smoke test: passed.
- SwiftPM tests: passed, 231 tests.
- Korean locale SwiftPM tests: passed, 231 tests.
- Release build: passed.
- CocoaPods lint: all podspecs passed validation.
- Xcode scheme tests: `libPhoneNumber`, `libPhoneNumberGeocoding`, and `libPhoneNumberShortNumber` passed on iPhone 17 simulator `C768167E-DCA0-42C0-A2C0-813F6189F418`.
- Whitespace check: passed.

## 2026-06-19: Google libphonenumber v9.0.33

### Scope

- Previous local main, testing, and short-number metadata matched Google libphonenumber `v9.0.32`.
- Updated main phone-number metadata to `v9.0.33`.
- Testing metadata was unchanged between `v9.0.32` and `v9.0.33`.
- Short-number metadata was unchanged between `v9.0.32` and `v9.0.33`.
- Regenerated geocoding metadata from `v9.0.33`; checked-in geocoding databases were unchanged.
- Regenerated carrier metadata from `v9.0.33`; packed metadata now has 31,017 prefix rows and 107 mobile portable regions.
- Regenerated timezone metadata from `v9.0.33`; packed metadata still has 3,294 prefix rows.
- Hardened maintenance scripts that read GitHub raw files to resolve version tags to peeled commit SHAs before downloading, avoiding annotated-tag raw URL availability issues.

### Commands

```bash
swift scripts/checkMetadataFreshness.swift --current-ref v9.0.32 --output .build/metadata-freshness-v9.0.32-to-v9.0.33
swift scripts/updateMetadata.swift v9.0.33 --dry-run --output-root .build/metadata-update/v9.0.33-dry-run
swift scripts/updateMetadata.swift v9.0.33 --output-root .build/metadata-update/v9.0.33
swift scripts/updateProjectVersions.swift 1.7.3
swift scripts/checkMetadataFreshness.swift --output .build/metadata-freshness --fail-on-update
swift scripts/checkUpstreamTestParity.swift --upstream-ref v9.0.33
swift scripts/checkUpstreamAPIParity.swift --upstream-ref v9.0.33
swift scripts/checkVersionConsistency.swift
swift scripts/checkUpstreamSourceDrift.swift --output .build/upstream-source-drift
scripts/testGeocodingMetadataUpdater.sh
swift test
LC_ALL=ko_KR.UTF-8 LANG=ko_KR.UTF-8 swift test
swift build -c release
swift scripts/publishPodspecs.swift --lint
swift scripts/testXcodeSchemes.swift --destination 'id=1451ACEF-2B8C-480B-9D1F-873DBD717BAF'
git diff --check
```

### Results

- Freshness check found Google libphonenumber `v9.0.33` as the latest upstream tag.
- Main phone-number metadata changed.
- Testing metadata was unchanged.
- Short-number metadata was unchanged.
- Metadata update resolved `v9.0.33` to peeled commit `5178ee5b450e37a3adda9808abb09200acbae5db` for raw metadata downloads.
- Carrier metadata changed to 31,017 prefix rows and 107 mobile portable regions.
- Timezone metadata source digest changed; row count stayed at 3,294.
- Geocoding metadata was unchanged after regeneration.
- Freshness re-check with `--fail-on-update`: metadata is up to date.
- Upstream JS test parity: passed, 173 upstream JS tests and 181 local ObjC tests.
- Upstream JS API parity: passed, 66 upstream JS public prototype methods and 93 local ObjC public selectors.
- Version consistency: passed for `1.7.3`.
- Source/resource drift check: passed, 0 changed tracked files from Google `master`.
- Geocoding metadata updater smoke test: passed.
- SwiftPM tests: passed, 231 tests.
- Korean locale SwiftPM tests: passed, 231 tests.
- Release build: passed.
- CocoaPods lint: all podspecs passed validation.
- Xcode scheme tests: `libPhoneNumber`, `libPhoneNumberGeocoding`, and `libPhoneNumberShortNumber` passed on iPhone 16 simulator `1451ACEF-2B8C-480B-9D1F-873DBD717BAF`.
- Whitespace check: passed.

## 2026-06-04: Google libphonenumber v9.0.32

### Scope

- Previous local main, testing, and short-number metadata matched Google libphonenumber `v9.0.31`.
- Updated main phone-number metadata to `v9.0.32`.
- Testing metadata was unchanged between `v9.0.31` and `v9.0.32`.
- Short-number metadata was unchanged between `v9.0.31` and `v9.0.32`.
- Regenerated geocoding metadata from `v9.0.32`; checked-in geocoding databases were unchanged.
- Regenerated carrier metadata from `v9.0.32`; packed metadata now has 31,024 prefix rows and 107 mobile portable regions.
- Regenerated timezone metadata from `v9.0.32`; packed metadata still has 3,294 prefix rows.

### Commands

```bash
swift scripts/checkMetadataFreshness.swift --output .build/metadata-freshness
swift scripts/updateMetadata.swift v9.0.32 --dry-run --output-root .build/metadata-update/v9.0.32-dry-run
swift scripts/updateMetadata.swift v9.0.32 --output-root .build/metadata-update/v9.0.32
swift scripts/updateProjectVersions.swift 1.7.2
swift scripts/checkMetadataFreshness.swift --output .build/metadata-freshness --fail-on-update
swift scripts/checkUpstreamTestParity.swift --upstream-ref v9.0.32
swift scripts/checkUpstreamAPIParity.swift --upstream-ref v9.0.32
swift scripts/checkVersionConsistency.swift
swift test
LC_ALL=ko_KR.UTF-8 LANG=ko_KR.UTF-8 swift test
swift build -c release
swift scripts/publishPodspecs.swift --lint
git diff --check
```

### Results

- Freshness check found Google libphonenumber `v9.0.32` as the latest upstream tag.
- Main phone-number metadata changed.
- Testing metadata was unchanged.
- Short-number metadata was unchanged.
- Carrier metadata changed to 31,024 prefix rows and 107 mobile portable regions.
- Timezone metadata source digest changed; row count stayed at 3,294.
- Geocoding metadata was unchanged after regeneration.
- Freshness re-check with `--fail-on-update`: metadata is up to date.
- Upstream JS test parity: passed, 172 upstream JS tests and 180 local ObjC tests.
- Upstream JS API parity: passed, 66 upstream JS public prototype methods and 93 local ObjC public selectors.
- Version consistency: passed for `1.7.2`.
- SwiftPM tests: passed, 230 tests.
- Korean locale SwiftPM tests: passed, 230 tests.
- Release build: passed.
- CocoaPods lint: all podspecs available at release time passed validation.
- Whitespace check: passed.

## 2026-05-23: Google libphonenumber v9.0.31

### Scope

- Previous local main, testing, and short-number metadata matched Google libphonenumber `v9.0.30`.
- Updated main phone-number metadata to `v9.0.31`.
- Updated short-number metadata to `v9.0.31`.
- Testing metadata was unchanged between `v9.0.30` and `v9.0.31`.
- Verified issue #447 with a bundled-metadata regression test using the issue-style Uganda mobile input `+25679(4)123456`.

### Issue #447 Verification

The Uganda mobile pattern changed from `9[0-3589]` to `9[0-589]`, which includes the `794` range.

The new regression test failed against the previous `v9.0.30` metadata because the parsed number was not valid for `UG` and its type was `UNKNOWN`. After regenerating from `v9.0.31`, the same issue-style input passed and classified the number as `MOBILE`.

### Commands

```bash
swift scripts/checkMetadataFreshness.swift --output .build/metadata-freshness
swift test --filter PhoneNumberSwiftCoreTests/testUganda794MobileRangeFromIssue447
swift scripts/metadataGenerator.swift v9.0.31 --pretty
swift test --filter PhoneNumberSwiftCoreTests/testUganda794MobileRangeFromIssue447
swift scripts/updateProjectVersions.swift 1.7.1
swift scripts/checkMetadataFreshness.swift --current-ref v9.0.31 --output .build/metadata-freshness
swift scripts/checkUpstreamTestParity.swift --upstream-ref v9.0.31
swift scripts/checkUpstreamAPIParity.swift --upstream-ref v9.0.31
swift scripts/checkVersionConsistency.swift
swift test
LC_ALL=ko_KR.UTF-8 LANG=ko_KR.UTF-8 swift test
swift build -c release
git diff --check

xcodebuild test -scheme libPhoneNumber -destination 'id=1451ACEF-2B8C-480B-9D1F-873DBD717BAF' -derivedDataPath /tmp/libphone-xc-core-dd
xcodebuild test -scheme libPhoneNumberGeocoding -destination 'id=1451ACEF-2B8C-480B-9D1F-873DBD717BAF' -derivedDataPath /tmp/libphone-xc-geocoding-dd
xcodebuild test -scheme libPhoneNumberShortNumber -destination 'id=1451ACEF-2B8C-480B-9D1F-873DBD717BAF' -derivedDataPath /tmp/libphone-xc-shortnumber-dd

pod lib lint libPhoneNumber-iOS.podspec --allow-warnings
pod lib lint libPhoneNumberGeocoding.podspec --allow-warnings --include-podspecs='*.podspec'
pod lib lint libPhoneNumberShortNumber.podspec --allow-warnings --include-podspecs='*.podspec'
pod lib lint libPhoneNumberCarrier.podspec --allow-warnings --include-podspecs='*.podspec'
pod lib lint libPhoneNumberTimeZones.podspec --allow-warnings --include-podspecs='*.podspec'
pod lib lint libPhoneNumber-iOS-SwiftCore.podspec --allow-warnings --include-podspecs='*.podspec'
pod lib lint libPhoneNumber-iOS-SwiftGeocoding.podspec --allow-warnings --include-podspecs='*.podspec'
pod lib lint libPhoneNumber-iOS-SwiftShortNumber.podspec --allow-warnings --include-podspecs='*.podspec'
pod lib lint libPhoneNumber-iOS-SwiftCarrier.podspec --allow-warnings --include-podspecs='*.podspec'
pod lib lint libPhoneNumber-iOS-SwiftTimeZones.podspec --allow-warnings --include-podspecs='*.podspec'
pod lib lint libPhoneNumber-iOS-SwiftUI.podspec --allow-warnings --include-podspecs='*.podspec'
pod lib lint libPhoneNumber-iOS-SwiftUIEnrichment.podspec --allow-warnings --include-podspecs='*.podspec'
pod lib lint libPhoneNumber-iOS-Swift.podspec --allow-warnings --include-podspecs='*.podspec'
```

### Results

- Freshness check found Google libphonenumber `v9.0.31` as the latest upstream tag.
- Main phone-number metadata changed.
- Short-number metadata changed.
- Testing metadata was unchanged.
- Issue #447 regression test: failed before the metadata update and passed after the metadata update.
- SwiftPM tests: passed, 230 tests.
- Korean locale SwiftPM tests: passed, 230 tests.
- Release build: passed.
- Whitespace check: passed.
- Upstream JS test parity: passed, 172 upstream JS tests and 180 local ObjC tests.
- Upstream JS API parity: passed, 66 upstream JS public prototype methods and 93 local ObjC public selectors.
- Version consistency: passed for `1.7.1`.
- Xcode scheme tests: `libPhoneNumber`, `libPhoneNumberGeocoding`, and `libPhoneNumberShortNumber` passed on iPhone 16 simulator `1451ACEF-2B8C-480B-9D1F-873DBD717BAF`.
- CocoaPods lint: all podspecs available at release time passed validation.
- Freshness re-check with `--current-ref v9.0.31`: metadata is up to date.

## 2026-05-12: Google libphonenumber v9.0.30

### Scope

- Previous local main and short-number metadata matched Google libphonenumber `v9.0.25`.
- Updated main phone-number metadata to `v9.0.30`.
- Updated short-number metadata to `v9.0.30`.
- Updated testing metadata to `v9.0.30`.
- Updated geocoding metadata to `v9.0.30`.
- Added geocoding locale database `kk.db`.

### Upstream Logic And Test Comparison

Compared these JavaScript files between `v9.0.25` and `v9.0.30`:

- `javascript/i18n/phonenumbers/phonenumberutil.js`
- `javascript/i18n/phonenumbers/phonenumberutil_test.js`
- `javascript/i18n/phonenumbers/asyoutypeformatter.js`
- `javascript/i18n/phonenumbers/asyoutypeformatter_test.js`
- `javascript/i18n/phonenumbers/shortnumberinfo.js`
- `javascript/i18n/phonenumbers/shortnumberinfo_test.js`

Result: all files were unchanged. No required ObjC logic port or new upstream JS test port was identified for this metadata update.

Upstream Java had a `PhoneNumberUtil.formatInOriginalFormat` refactor between `v9.0.25` and `v9.0.30`, but the JavaScript implementation remained unchanged. This project tracks Google JavaScript parity, so no immediate ObjC change was applied for that Java-only diff.

Carrier and timezone data changed upstream and are now packaged as opt-in modules after this baseline.

### Commands

```bash
swift scripts/metadataGenerator.swift v9.0.30 --pretty
swift scripts/updateGeocodingMetadata.swift v9.0.30 --replace-bundle
swift scripts/updateCarrierMetadata.swift v9.0.30 --replace-bundle --output .build/carrier-metadata/v9.0.30
swift scripts/updateTimeZonesMetadata.swift v9.0.30 --replace-bundle --output .build/timezone-metadata/v9.0.30

swift scripts/checkUpstreamTestParity.swift --upstream-ref v9.0.30
swift scripts/checkUpstreamAPIParity.swift --upstream-ref v9.0.30
swift scripts/checkVersionConsistency.swift
swift test
LC_ALL=ko_KR.UTF-8 LANG=ko_KR.UTF-8 swift test
swift build -c release
git diff --check

pod lib lint libPhoneNumber-iOS.podspec --allow-warnings
pod lib lint libPhoneNumberGeocoding.podspec --allow-warnings --include-podspecs='*.podspec'
pod lib lint libPhoneNumberShortNumber.podspec --allow-warnings --include-podspecs='*.podspec'
pod lib lint libPhoneNumberCarrier.podspec --allow-warnings --include-podspecs='*.podspec'
pod lib lint libPhoneNumberTimeZones.podspec --allow-warnings --include-podspecs='*.podspec'
pod lib lint libPhoneNumber-iOS-SwiftCore.podspec --allow-warnings --include-podspecs='*.podspec'
pod lib lint libPhoneNumber-iOS-SwiftGeocoding.podspec --allow-warnings --include-podspecs='*.podspec'
pod lib lint libPhoneNumber-iOS-SwiftShortNumber.podspec --allow-warnings --include-podspecs='*.podspec'
pod lib lint libPhoneNumber-iOS-SwiftCarrier.podspec --allow-warnings --include-podspecs='*.podspec'
pod lib lint libPhoneNumber-iOS-SwiftTimeZones.podspec --allow-warnings --include-podspecs='*.podspec'
pod lib lint libPhoneNumber-iOS-SwiftUI.podspec --allow-warnings --include-podspecs='*.podspec'
pod lib lint libPhoneNumber-iOS-SwiftUIEnrichment.podspec --allow-warnings --include-podspecs='*.podspec'
pod lib lint libPhoneNumber-iOS-Swift.podspec --allow-warnings --include-podspecs='*.podspec'
```

### Results

- Upstream JS test parity: passed, 172 upstream JS tests and 180 local ObjC tests.
- Upstream JS API parity: passed, 66 upstream JS public prototype methods and 93 local ObjC public selectors.
- Version consistency: passed for `1.4.0`.
- SwiftPM default locale tests: passed, 204 tests.
- SwiftPM Korean locale tests: passed, 204 tests.
- Release build: passed.
- Whitespace check: passed.
- CocoaPods lint: all podspecs available at release time passed validation.
- Geocoding database sanity check: 34 databases, `en.db` has 151 geocoding tables, `kk.db` has 1 geocoding table.
- Carrier metadata sanity check: 31,001 prefix rows, 107 mobile portable regions, packed database about 2.0 MB.
- Timezone metadata sanity check: 3,294 prefix rows, packed database about 232 KB.

### Notes

- `libPhoneNumberGeocoding` and `libPhoneNumberShortNumber` still emit CocoaPods Swift version warnings because those podspecs do not specify Swift version metadata. Validation passes with `--allow-warnings`.
- No malformed geocoding database names such as `(null)*.db` were generated.

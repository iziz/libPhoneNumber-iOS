# Release Runbook

Use this runbook for metadata updates, version bumps, validation, GitHub releases, and CocoaPods distribution. Keep command outputs and upstream refs in the pull request so future releases can audit the release decision from code and logs instead of memory.

## Release Types

- Patch release: bug fixes or metadata-only updates.
- Minor release: additive public API, new modules, or metadata work that also changes public behavior beyond freshness.
- Major release: breaking API or packaging changes.

Metadata-only releases should normally be patch releases. Do not add local metadata overrides unless the requirements in `docs/METADATA_PATCH_POLICY.md` are met.

## Preflight

Start from a clean working tree:

```bash
git status --short
```

Check the current local metadata ref and latest upstream candidate:

```bash
swift scripts/checkMetadataFreshness.swift --output .build/metadata-freshness
```

Review these generated artifacts before deciding scope:

- `.build/metadata-freshness/metadata-diff-summary.md`
- `.build/metadata-freshness/metadata-update-issue.md`
- `.build/metadata-freshness/metadata-update-pr.md`
- `.build/metadata-freshness/metadata-update-log-entry.md`

If the release is for a user-reported numbering-plan issue, add or run a focused regression test that proves the old metadata fails and the new metadata fixes the case.

## Update Metadata

Run the all-in-one metadata updater first. Use `--dry-run` to validate downloads, parsing, and generated outputs without changing checked-in metadata:

```bash
swift scripts/updateMetadata.swift <metadata-ref> --dry-run
```

Update all checked-in metadata families:

```bash
swift scripts/updateMetadata.swift <metadata-ref>
```

Limit the update when only specific metadata families are in scope:

```bash
swift scripts/updateMetadata.swift <metadata-ref> --only main,geocoding
swift scripts/updateMetadata.swift <metadata-ref> --skip carrier,timezones
```

The wrapper runs these underlying generators in order:

- `scripts/metadataGenerator.swift` for main, testing, and short-number metadata.
- `scripts/updateGeocodingMetadata.swift` for geocoding databases.
- `scripts/updateCarrierMetadata.swift` for carrier metadata.
- `scripts/updateTimeZonesMetadata.swift` for timezone metadata.
- `scripts/checkMetadataFreshness.swift --current-ref <metadata-ref>` after checked-in updates.

Use the individual generator scripts only when debugging or intentionally updating one metadata family outside the normal release flow.

## Version Bump

Update all project, podspec, dependency, and README version references:

```bash
swift scripts/updateProjectVersions.swift <new-version>
```

Confirm version alignment:

```bash
swift scripts/checkVersionConsistency.swift
```

## Validation

Run upstream parity checks against the exact metadata ref:

```bash
swift scripts/checkUpstreamTestParity.swift --upstream-ref <metadata-ref>
swift scripts/checkUpstreamAPIParity.swift --upstream-ref <metadata-ref>
```

Run the local SwiftPM baseline:

```bash
swift test
LC_ALL=ko_KR.UTF-8 LANG=ko_KR.UTF-8 swift test
swift build -c release
git diff --check
```

Run the main Xcode schemes:

```bash
swift scripts/testXcodeSchemes.swift
```

If the simulator destination is ambiguous, use a concrete UDID:

```bash
xcodebuild -scheme libPhoneNumber -showdestinations
swift scripts/testXcodeSchemes.swift --destination 'id=<simulator-udid>'
```

Run CocoaPods lint for every shipped podspec when packaging, dependency, or release metadata changed:

```bash
swift scripts/publishPodspecs.swift --lint
```

The all-in-one updater runs the freshness check after checked-in updates. Run it manually only if you used `--skip-freshness-check` or individual generator scripts:

```bash
swift scripts/checkMetadataFreshness.swift --current-ref <metadata-ref> --output .build/metadata-freshness
```

## Update Release Notes

Update `docs/METADATA_UPDATE_LOG.md` for metadata releases. Include:

- Previous local upstream ref.
- New upstream ref.
- Which metadata families changed.
- Issue-specific verification, when applicable.
- Commands that were run.
- Test, parity, build, lint, and freshness results.

The generated `.build/metadata-freshness/metadata-update-log-entry.md` is a starting point, not a substitute for recording release-specific results.

## Pull Request

Open a pull request that includes:

- Upstream metadata ref or source commit.
- Summary of changed metadata families and behavior impact.
- Links to issue-specific verification, if any.
- Upstream parity results.
- Local validation results.
- CocoaPods lint results when podspecs or packaging are affected.

## GitHub Release

After merge, create the GitHub release for the new version tag. The tag must match each podspec `s.source` tag and `s.version`. CocoaPods users install from this tag, so a mismatch breaks their installs.

Before creating the release, confirm the version alignment from the release checkout:

```bash
swift scripts/checkVersionConsistency.swift
```

## CocoaPods Distribution

CocoaPods Trunk [became read-only on December 2, 2026](https://blog.cocoapods.org/CocoaPods-Specs-Repo/) and no longer accepts new podspecs. `2.1.5` is the last version on Trunk. Do not run `swift scripts/publishPodspecs.swift --publish`: Trunk rejects every push, as it did for `2.1.6`.

Later versions reach CocoaPods users through the release tag. They point each pod at the tag in their Podfile, as described in the README's CocoaPods section. That makes these checks the CocoaPods part of a release:

- Keep every root `*.podspec` at the release version. `swift scripts/checkVersionConsistency.swift` verifies it.
- Keep every podspec lint-clean. `swift scripts/publishPodspecs.swift --lint` covers all of them in dependency order, and CI runs the same lint.
- Say in the release notes that the version is not on Trunk and installs from the Git tag.

Do not change podspecs to work around the Trunk freeze.

## Final Verification

After creating the release, confirm that the tag resolves to the merged release commit:

```bash
git fetch --tags origin
git rev-parse '<new-version>^{commit}'
```

Confirm that the post-merge CI run and a manual Upstream Drift run pass on that commit.

When podspecs, dependencies, or packaging changed, also install from the tag in a scratch project. List the changed pod and every pod it depends on, each with `:git` and `:tag`, and run `pod install`.

The release is complete when the tag, the GitHub release, and these checks agree. Record anything that affected the release process in the release notes.

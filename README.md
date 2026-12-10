[![CocoaPods](https://img.shields.io/cocoapods/p/libPhoneNumber-iOS.svg?style=flat)](https://cocoapods.org/pods/libPhoneNumber-iOS)
[![CocoaPods](https://img.shields.io/cocoapods/v/libPhoneNumber-iOS.svg?style=flat)](https://cocoapods.org/pods/libPhoneNumber-iOS)
[![Swift Package Manager](https://img.shields.io/badge/SPM-supported-orange.svg?style=flat)](https://swift.org/package-manager/)
[![Carthage compatible](https://img.shields.io/badge/Carthage-compatible-4BC51D.svg?style=flat)](https://github.com/Carthage/Carthage)

# libPhoneNumber for iOS

Apple-platform port of Google's [libphonenumber](https://github.com/google/libphonenumber) metadata and behavior, with a stable Objective-C core and Swift-first facades for modern Swift apps.

Use the Objective-C API when you need source-compatible legacy integration. Use the Swift facade modules when you want value-oriented parsing, formatting, validation, geocoding, short-number support, or a SwiftUI phone input.

## Why This Library

- Objective-C core remains the source of truth for parsing, formatting, validation, geocoding, and short-number behavior.
- Swift facade modules provide smaller, task-focused imports for new Swift code.
- SwiftUI phone input is available as an opt-in module instead of being bundled into the core parser.
- Swift Package Manager and CocoaPods are both supported. CocoaPods releases after 2.1.5 install from Git tags.
- Metadata updates are tracked against Google libphonenumber with parity checks and review artifacts.

## Requirements

| Platform | Minimum version |
| --- | --- |
| iOS | 15.0 |
| macCatalyst | 15.0 |
| tvOS | 15.0 |
| watchOS | 9.0 |
| macOS | 12.0 |
| visionOS | 1.0 |

These are the lowest deployment targets Xcode 27 accepts. Version 1.7.x
supports iOS 12, tvOS 12, watchOS 4, and macOS 10.13, but cannot be built
with Xcode 27.

The Swift package requires Swift 6 tools and builds in the Swift 6 language
mode. The CocoaPods specs accept Swift 5.9 or 6.0.

## Recommended Setup

For most Swift apps, start with the core Swift facade:

```swift
.product(name: "libPhoneNumberSwiftCore", package: "libPhoneNumber")
```

Add optional modules only when needed:

```swift
.product(name: "libPhoneNumberSwiftGeocoding", package: "libPhoneNumber")
.product(name: "libPhoneNumberSwiftShortNumber", package: "libPhoneNumber")
.product(name: "libPhoneNumberSwiftCarrier", package: "libPhoneNumber")
.product(name: "libPhoneNumberSwiftTimeZones", package: "libPhoneNumber")
.product(name: "libPhoneNumberSwiftUI", package: "libPhoneNumber")
.product(name: "libPhoneNumberSwiftUIEnrichment", package: "libPhoneNumber")
```

Use the umbrella product when you want one non-UI import for core, geocoding, and short-number facades:

```swift
.product(name: "libPhoneNumberIOSSwift", package: "libPhoneNumber")
```

For CocoaPods Swift apps:

```ruby
pod 'libPhoneNumber-iOS-SwiftCore', '~> 2.1'
```

For the CocoaPods umbrella facade:

```ruby
pod 'libPhoneNumber-iOS-Swift', '~> 2.1'
```

These version requirements resolve to 2.1.5 at most. See [CocoaPods](#cocoapods) for later releases.

Then import the umbrella module as:

```swift
import libPhoneNumberIOSSwift
```

## Products

| Product | Package manager | Use when |
| --- | --- | --- |
| `libPhoneNumberSwiftCore` | SPM, CocoaPods | You need Swift parsing, formatting, validation, and as-you-type formatting. |
| `libPhoneNumberSwiftGeocoding` | SPM, CocoaPods | You need Swift offline geocoding on top of the core facade. |
| `libPhoneNumberSwiftShortNumber` | SPM, CocoaPods | You need Swift emergency-number and short-code support. |
| `libPhoneNumberSwiftCarrier` | SPM, CocoaPods | You need Swift carrier prefix lookup. |
| `libPhoneNumberSwiftTimeZones` | SPM, CocoaPods | You need Swift timezone prefix lookup. |
| `libPhoneNumberSwiftUI` | SPM, CocoaPods | You need a SwiftUI phone-number input component. |
| `libPhoneNumberSwiftUIEnrichment` | SPM, CocoaPods | You want carrier/timezone metadata connected to SwiftUI field state. |
| `libPhoneNumberIOSSwift` | SPM, CocoaPods umbrella module | You want one non-UI Swift import for core, geocoding, and short-number facades. |
| `libPhoneNumber` | SPM, CocoaPods, Carthage, manual | You need the stable Objective-C core API. |
| `libPhoneNumberGeocoding` | SPM, CocoaPods | You need Objective-C offline geocoding APIs. |
| `libPhoneNumberShortNumber` | SPM, CocoaPods | You need Objective-C emergency-number and short-code APIs. |
| `libPhoneNumberCarrier` | SPM, CocoaPods | You need Objective-C carrier prefix lookup APIs. |
| `libPhoneNumberTimeZones` | SPM, CocoaPods | You need Objective-C timezone prefix lookup APIs. |

The SwiftUI module is intentionally separate from the umbrella module because it is UI-specific and requires SwiftUI runtime availability.

Choose the smallest product that matches the app. Geocoding, carrier, and timezone modules are opt-in because they ship metadata bundles. Carrier names are original-assignment hints and may be misleading in mobile-number-portable regions; use the safe-display API for user-facing carrier labels. Timezone lookup returns possible CLDR timezone IDs from prefix metadata, not the user's current location.

## Installation

### Swift Package Manager

Add this repository as a package dependency:

```text
https://github.com/iziz/libPhoneNumber-iOS
```

Select only the products your app needs:

```swift
.product(name: "libPhoneNumberSwiftCore", package: "libPhoneNumber")
.product(name: "libPhoneNumberSwiftGeocoding", package: "libPhoneNumber")
.product(name: "libPhoneNumberSwiftShortNumber", package: "libPhoneNumber")
.product(name: "libPhoneNumberSwiftCarrier", package: "libPhoneNumber")
.product(name: "libPhoneNumberSwiftTimeZones", package: "libPhoneNumber")
.product(name: "libPhoneNumberSwiftUI", package: "libPhoneNumber")
.product(name: "libPhoneNumberSwiftUIEnrichment", package: "libPhoneNumber")
.product(name: "libPhoneNumberIOSSwift", package: "libPhoneNumber")
```

Objective-C-compatible products are also available:

```swift
.product(name: "libPhoneNumber", package: "libPhoneNumber")
.product(name: "libPhoneNumberGeocoding", package: "libPhoneNumber")
.product(name: "libPhoneNumberShortNumber", package: "libPhoneNumber")
.product(name: "libPhoneNumberCarrier", package: "libPhoneNumber")
.product(name: "libPhoneNumberTimeZones", package: "libPhoneNumber")
```

### CocoaPods

Core Objective-C API:

```ruby
pod 'libPhoneNumber-iOS', '~> 2.1'
```

Swift facade modules:

```ruby
pod 'libPhoneNumber-iOS-SwiftCore', '~> 2.1'
pod 'libPhoneNumber-iOS-SwiftGeocoding', '~> 2.1'
pod 'libPhoneNumber-iOS-SwiftShortNumber', '~> 2.1'
pod 'libPhoneNumber-iOS-SwiftCarrier', '~> 2.1'
pod 'libPhoneNumber-iOS-SwiftTimeZones', '~> 2.1'
pod 'libPhoneNumber-iOS-SwiftUI', '~> 2.1'
pod 'libPhoneNumber-iOS-SwiftUIEnrichment', '~> 2.1'
```

Swift umbrella facade:

```ruby
pod 'libPhoneNumber-iOS-Swift', '~> 2.1'
```

Objective-C optional modules:

```ruby
pod 'libPhoneNumberGeocoding', '~> 2.1'
pod 'libPhoneNumberShortNumber', '~> 2.1'
pod 'libPhoneNumberCarrier', '~> 2.1'
pod 'libPhoneNumberTimeZones', '~> 2.1'
```

#### Releases After 2.1.5

CocoaPods Trunk [became read-only on December 2, 2026](https://blog.cocoapods.org/CocoaPods-Specs-Repo/) and no longer accepts new podspecs. The version requirements above still install, but they resolve to 2.1.5 at most. To use a later release, point each pod at this repository's Git tag:

```ruby
libphonenumber = { :git => 'https://github.com/iziz/libPhoneNumber-iOS.git', :tag => '2.1.6' }

pod 'libPhoneNumber-iOS', libphonenumber
pod 'libPhoneNumber-iOS-SwiftCore', libphonenumber
```

Replace `2.1.6` with the [latest release](https://github.com/iziz/libPhoneNumber-iOS/releases/latest) tag.

List every pod in the dependency chain this way, not only the one you import. A pod installed from Git still declares its dependencies by version, and Trunk cannot supply versions after 2.1.5. For example, `libPhoneNumber-iOS-SwiftGeocoding` also needs `libPhoneNumber-iOS`, `libPhoneNumber-iOS-SwiftCore`, and `libPhoneNumberGeocoding`. The `s.dependency` lines in each podspec name what it needs.

### Carthage

Add this to your `Cartfile`:

```ogdl
github "iziz/libPhoneNumber-iOS"
```

### Manual Integration

Add the source files from the modules you need and link `Contacts.framework` for the core library.

## Swift Quick Start

Prefer `libPhoneNumberSwiftCore` for new Swift code that only needs parsing, formatting, validation, and as-you-type formatting:

```swift
import libPhoneNumberSwiftCore

let phoneUtil = PhoneNumberUtility.shared
let phoneNumber = try phoneUtil.parse("01065431234", defaultRegion: "KR")

let e164 = try phoneUtil.format(phoneNumber, as: .e164)
let isValid = phoneUtil.isValidNumber(phoneNumber)
let numberType = phoneUtil.type(of: phoneNumber)
```

The Swift facade delegates to the Objective-C implementation. Phone-number parsing and validation logic should stay in the Objective-C core so upstream behavior remains centralized.

For storage, concurrency boundaries, or API responses, use the immutable value wrapper:

```swift
let value = try phoneUtil.value(from: "01065431234", defaultRegion: "KR").get()

value.e164
value.regionCode
value.nationalSignificantNumber
value.type
```

### Concurrency

`PhoneNumberUtility`, `PhoneNumberGeocoder`, `ShortNumberUtility`,
`PhoneNumberCarrierMapper`, and `PhoneNumberTimeZonesMapper` are `Sendable`.
Their shared instances can be used from any task without a Swift 6 concurrency
error. The conformances are `@unchecked`, resting on the locking inside the
Objective-C core, and the package's concurrency tests exercise the shared
instances under load with the thread sanitizer enabled.

Two types are deliberately not `Sendable`:

- `PhoneNumber` (the Objective-C model object) is a mutable reference type. Keep
  it inside the scope that parsed it and use `PhoneNumberValue` for anything
  that is stored, encoded, or crosses an actor boundary.
- `AsYouTypeFormatter` accumulates the digits entered so far. Create one per
  input field.

### As-You-Type Formatting

```swift
import libPhoneNumberSwiftCore

let formatter = AsYouTypeFormatter(regionCode: "US")

formatter.inputDigit("6") // "6"
formatter.inputDigit("5") // "65"
formatter.inputDigit("0") // "650"
formatter.inputDigit("2") // "650-2"
```

### Short Numbers

```swift
import libPhoneNumberSwiftCore
import libPhoneNumberSwiftShortNumber

let phoneUtil = PhoneNumberUtility.shared
let shortUtil = ShortNumberUtility.shared
let number = try phoneUtil.parse("911", defaultRegion: "US")

shortUtil.isValidShortNumber(number, forRegion: "US")
shortUtil.connectsToEmergencyNumber("911", forRegion: "US")
shortUtil.expectedCost(of: number, forRegion: "US")
```

### Geocoding

```swift
import libPhoneNumberSwiftCore
import libPhoneNumberSwiftGeocoding

let phoneUtil = PhoneNumberUtility.shared
let geocoder = PhoneNumberGeocoder.shared
let number = try phoneUtil.parse("16502530000", defaultRegion: "US")

let description = geocoder.description(for: number, languageCode: "en")
```

Only the English database carries worldwide coverage. The other languages ship
their own country, so a lookup outside it falls back to the localized country
name rather than a locality.

### Carrier

```swift
import libPhoneNumberSwiftCore
import libPhoneNumberSwiftCarrier

let phoneUtil = PhoneNumberUtility.shared
let mapper = PhoneNumberCarrierMapper.shared
let number = try phoneUtil.parse("+244917654321", defaultRegion: "AO")

let carrier = mapper.safeDisplayName(for: number, localeCode: "en")
```

### Timezones

```swift
import libPhoneNumberSwiftCore
import libPhoneNumberSwiftTimeZones

let phoneUtil = PhoneNumberUtility.shared
let mapper = PhoneNumberTimeZonesMapper.shared
let number = try phoneUtil.parse("16502530000", defaultRegion: "US")

let timeZones = mapper.timeZones(for: number)
```

### SwiftUI Phone Input

```swift
import SwiftUI
import libPhoneNumberSwiftUI

struct PhoneForm: View {
  @State private var phoneNumber = ""
  @State private var e164: String?

  var body: some View {
    PhoneNumberTextField(
      "Phone number",
      text: $phoneNumber,
      defaultRegion: "US",
      onStateChange: { state in
        e164 = state.e164
      },
      regionPicker: { region in
        Text(region)
      }
    )
  }
}
```

### SwiftUI Carrier And Timezone Enrichment

```swift
import SwiftUI
import libPhoneNumberSwiftUI
import libPhoneNumberSwiftUIEnrichment

struct EnrichedPhoneForm: View {
  @State private var phoneNumber = ""
  @State private var carrierName: String?
  @State private var timeZones: [String] = []

  private let formatter = PhoneNumberFieldFormatter(
    enricher: CarrierTimeZonesPhoneNumberEnricher(localeCode: "en")
  )

  var body: some View {
    PhoneNumberTextField(
      "Phone number",
      text: $phoneNumber,
      defaultRegion: "AO",
      formatter: formatter,
      onStateChange: { state in
        carrierName = state.enrichment?.carrierName
        timeZones = state.enrichment?.timeZones ?? []
      }
    )
  }
}
```

## Objective-C Usage

Use `NBPhoneNumberUtil` when integrating from Objective-C or when you need direct access to the core API:

```objc
NBPhoneNumberUtil *phoneUtil = [NBPhoneNumberUtil sharedInstance];
NSError *error = nil;

NBPhoneNumber *phoneNumber = [phoneUtil parse:@"6766077303"
                                defaultRegion:@"AT"
                                        error:&error];

if (phoneNumber != nil && error == nil) {
  NSLog(@"isValidPhoneNumber ? %@", [phoneUtil isValidNumber:phoneNumber] ? @"YES" : @"NO");

  NSLog(@"E164          : %@", [phoneUtil format:phoneNumber
                                    numberFormat:NBEPhoneNumberFormatE164
                                           error:&error]);
  NSLog(@"INTERNATIONAL : %@", [phoneUtil format:phoneNumber
                                    numberFormat:NBEPhoneNumberFormatINTERNATIONAL
                                           error:&error]);
  NSLog(@"NATIONAL      : %@", [phoneUtil format:phoneNumber
                                    numberFormat:NBEPhoneNumberFormatNATIONAL
                                           error:&error]);
  NSLog(@"RFC3966       : %@", [phoneUtil format:phoneNumber
                                    numberFormat:NBEPhoneNumberFormatRFC3966
                                           error:&error]);
} else {
  NSLog(@"Error: %@", error.localizedDescription);
}
```

### Objective-C As-You-Type Formatting

```objc
NBAsYouTypeFormatter *formatter = [[NBAsYouTypeFormatter alloc] initWithRegionCode:@"US"];

NSLog(@"%@", [formatter inputDigit:@"6"]); // "6"
NSLog(@"%@", [formatter inputDigit:@"5"]); // "65"
NSLog(@"%@", [formatter inputDigit:@"0"]); // "650"
NSLog(@"%@", [formatter inputDigit:@"2"]); // "650-2"
```

## Swift Bridging For Legacy Integrations

Existing Swift projects can continue to import Objective-C headers directly.

For manual integration:

```objc
#import "NBPhoneNumberUtil.h"
#import "NBPhoneNumber.h"
```

For CocoaPods:

```objc
#import "libPhoneNumber_iOS/NBPhoneNumberUtil.h"
#import "libPhoneNumber_iOS/NBPhoneNumber.h"
```

New Swift code should prefer `libPhoneNumberSwiftCore` unless it specifically needs geocoding, short-number support, or Objective-C API details.

## Metadata Freshness

Phone-number behavior is driven by Google's libphonenumber metadata. Metadata or upstream behavior changes should be reviewed in a normal PR with:

- The Google libphonenumber version or commit used.
- Main metadata changes.
- Geocoding metadata changes, if applicable.
- Upstream test parity results.
- Upstream API parity results.
- Local validation results.

Generate a current-vs-upstream freshness report:

```bash
swift scripts/checkMetadataFreshness.swift --output .build/metadata-freshness
```

The script writes review artifacts only. It does not modify checked-in metadata.

For user-reported numbering-plan gaps that are not yet in upstream metadata, follow the [metadata patch policy](docs/METADATA_PATCH_POLICY.md). Local metadata overrides must be evidence-backed, tested, and removed once upstream includes the change.

## Updating Metadata

Use the all-in-one updater for normal metadata releases:

```bash
swift scripts/updateMetadata.swift <libphonenumber-version> --dry-run
swift scripts/updateMetadata.swift <libphonenumber-version>
```

Use `--only main,geocoding` or `--skip carrier,timezones` when the release intentionally covers only specific metadata families. See the [release runbook](docs/RELEASE_RUNBOOK.md) for the full release flow.

### Direct Metadata Scripts

Use the individual generators only when debugging or intentionally updating one metadata family outside the normal release flow:

```bash
swift scripts/metadataGenerator.swift <libphonenumber-version> --pretty
swift scripts/updateGeocodingMetadata.swift <libphonenumber-version> --replace-bundle
swift scripts/updateCarrierMetadata.swift <libphonenumber-version> --replace-bundle
swift scripts/updateTimeZonesMetadata.swift <libphonenumber-version> --replace-bundle
```

Use `--output` to inspect generated review artifacts before replacing checked-in bundles. Use `--source` with the individual scripts when you already have a local Google libphonenumber checkout or extracted resource directory.

## Validation

Before merging behavior, metadata, packaging, or API changes, run the relevant checks from [docs/TESTING.md](docs/TESTING.md).

Common local checks:

```bash
swift scripts/checkVersionConsistency.swift
swift test
LC_ALL=ko_KR.UTF-8 LANG=ko_KR.UTF-8 swift test
swift build -c release
git diff --check
```

For Swift facade changes:

```bash
swift scripts/publishPodspecs.swift --lint
```

For Xcode schemes:

```bash
swift scripts/testXcodeSchemes.swift
```

## Release Checklist

1. Decide the next version:
   - Patch for bug fixes or metadata-only updates.
   - Minor for additive functionality or public API additions.
   - Major for breaking changes.
2. Update project versions:
   ```bash
   swift scripts/updateProjectVersions.swift <new-version>
   ```
3. Run the validation matrix.
4. Lint podspecs:
   ```bash
   swift scripts/publishPodspecs.swift --lint
   ```
5. Open a pull request with upstream version, parity results, and test results.
6. Create a GitHub release after merge. The release tag is also how CocoaPods users install the version, because CocoaPods Trunk is read-only and no longer accepts podspecs.

## Contributing

- [Changelog](CHANGELOG.md)
- [Contributing guide](CONTRIBUTING.md)
- [Security policy](SECURITY.md)

## Maintenance Guides

- [Upstream parity guide](docs/UPSTREAM_PARITY.md)
- [Testing guide](docs/TESTING.md)
- [Release runbook](docs/RELEASE_RUNBOOK.md)
- [Metadata patch policy](docs/METADATA_PATCH_POLICY.md)
- [Metadata update log](docs/METADATA_UPDATE_LOG.md)

## Links

- [Google libphonenumber](https://github.com/google/libphonenumber)
- [Latest release](https://github.com/iziz/libPhoneNumber-iOS/releases/latest)
- [CocoaPods: libPhoneNumber-iOS](https://cocoapods.org/pods/libPhoneNumber-iOS)
- [libPhoneNumberGeocoding README](libPhoneNumberGeocoding/README.md)
- [libPhoneNumberShortNumber README](libPhoneNumberShortNumber/README.md)

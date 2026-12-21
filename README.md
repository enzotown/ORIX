# OrixSign

OrixSign is the native SwiftUI iOS/iPadOS app in this repository. It is a separate project from `enzotown/orix-web`.

## Current foundation

- Native SwiftUI app target named `OrixSign`.
- OrixSign bundle identifier: `com.enzotown.orixsign`.
- iPhone and iPad target, iOS 17+.
- Dark purple interface, IPA file import, recent-import list, Library, Certificates and Settings sections.
- Importing or repackaging an IPA is never presented as cryptographic signing.

## Build

```bash
brew install xcodegen
xcodegen generate
open ORIX.xcodeproj
```

Build the `OrixSign` scheme in Xcode. GitHub Actions also builds the simulator target.

## Upstream research and licensing

- [Feather](https://github.com/claration/Feather) is GPL-3.0. Any code derived from it must preserve GPL-3.0 obligations and attribution.
- [KSign](https://github.com/Nyasami/Ksign) identifies GPL-3.0 and BSD-3-Clause licensed components. Each imported component must retain its applicable license and notices.
- ESign's original app source is not publicly available from its official GitHub organization. OrixSign will not copy proprietary app binaries or misrepresent third-party code as open source. ESign can inform high-level workflow ideas only.

OrixSign is an independent project. It is not affiliated with Feather, KSign, or ESign.

## Signing scope

The intended workflow is for a user's own legitimate Apple signing identity and matching provisioning profile. The app must verify certificate/profile compatibility and only show a signed state after a real cryptographic signing operation succeeds. It must not use shared leaked certificates or bypass Apple's certificate revocation and trust checks.

## Current status

This branch establishes the OrixSign app identity and build scheme. IPA import is present. Certificate import, provisioning-profile validation, the signing engine, and installation/export still need implementation and device testing.

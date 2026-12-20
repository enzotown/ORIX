# ORIX

ORIX is a native SwiftUI iOS app project for managing IPA imports and preparing legitimate app-signing workflows.

## Current foundation

- Native SwiftUI app shell with ORIX dark/purple visual identity.
- IPA file import using the iOS Files picker.
- Recent IPA list with file sizes.
- Dedicated Library, Certificates, and Settings sections.
- Clear signing-state messaging: importing or repacking an IPA does not cryptographically sign it.

## Build

This repository uses XcodeGen to generate the Xcode project:

    brew install xcodegen
    xcodegen generate
    open ORIX.xcodeproj

Then select an iOS device or simulator and build in Xcode.

## Signing requirements

A real iOS signing workflow needs a valid Apple code-signing identity (usually a .p12 export) and a matching provisioning profile. This starter does not claim to sign or install apps yet. Certificate handling, profile validation, entitlements, cryptographic signing, and supported installation/export workflows must be implemented and tested before any signed output is produced.

## Design reference

The original ORIX web project is maintained separately in enzotown/orix-web. This native project starts a SwiftUI implementation rather than embedding the old website.

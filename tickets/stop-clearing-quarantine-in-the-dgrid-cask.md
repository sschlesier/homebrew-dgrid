---
agent: "Use spx for every store step; never edit the store by hand. `spx help <command>` shows one command; `spx help --brief` the short guide."
title: Stop clearing quarantine in the DGrid cask
type: task
priority: 3
depends-on: [dgrid/sign-and-notarize-the-macos-release]
parent:
approved: "Scott Schlesier, 2026-12-14: Remove the quarantine stripping from the cask once a signed release exists. Cold read: not run"
status: done
---

Homebrew users of DGrid get the normal macOS Gatekeeper check instead of having the
quarantine attribute stripped on install.

## Context

The `dgrid` cask runs `xattr -cr` on the installed app because releases were not signed.
The Release workflow in the dgrid repo rewrites the cask's version and checksum on each
non-prerelease release and leaves the rest of the file alone.

## Acceptance criteria

- [x] The cask no longer removes extended attributes or otherwise bypasses Gatekeeper. [you]
- [x] The cask points at a non-prerelease release whose DMG is signed and notarized; the change does not merge before such a release exists. [you]
- [ ] Installing the cask leaves DGrid.app quarantined and accepted by Gatekeeper as a notarized Developer ID app. [default]

## Verification

- `brew style Casks/dgrid.rb`
- `brew audit --cask sschlesier/dgrid/dgrid`
- `brew reinstall --cask sschlesier/dgrid/dgrid`, then `xattr -p com.apple.quarantine /Applications/DGrid.app` succeeds and `spctl -a -vv /Applications/DGrid.app` reports `source=Notarized Developer ID`.

## Log

- 2026-12-14: Approved: Scott Schlesier, 2026-12-14: Remove the quarantine stripping from the cask once a signed release exists. Cold read: not run
- 2026-12-15: Started on branch stop-clearing-quarantine-in-the-dgrid-cask
- 2026-12-15: Implemented on branch stop-clearing-quarantine-cask (spx start logged stop-clearing-quarantine-in-the-dgrid-cask; worktree name differs). v1.9.0 DMG checked locally: spctl source=Notarized Developer ID, stapler valid, sha matches cask. brew style clean. brew audit by name and reinstall check the installed tap copy, not the branch, so they run after merge.
- 2026-12-15: Status: in-review
- 2026-12-15: Review round 1 dismissed: tickets/ copy of the spec is placed by spx place as part of pr-review (not an untraced change); suggested caveats note is outside the spec; aarch64-only DMG and release-workflow signing guard are pre-existing and out of scope.
- 2026-12-15: Status: done: Reviewed round 1: criteria 1-2 verified; criterion 3 (reinstall check) accepted as verifiable only after merge

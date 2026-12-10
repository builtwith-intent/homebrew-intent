# homebrew-intent

The [Homebrew](https://brew.sh) tap for [Intent](https://github.com/builtwith-intent/intent), the toolchain that keeps the why of agentic engineering in your repository. Intent's site is [builtwithintent.dev](https://builtwithintent.dev/).

```sh
brew install builtwith-intent/intent/intent
intent bootstrap
```

Run `intent bootstrap` once on each machine, after the first install. It writes the pointer that a project's pre-commit gate uses to find Intent. The formula's caveat says the same.

On a Mac, the `intent-app` cask installs Intent.app, the menubar app, and it installs the CLI through its dependency. The app needs macOS 26 or later.

```sh
brew install --cask builtwith-intent/intent/intent-app
```

To upgrade:

```sh
brew upgrade builtwith-intent/intent/intent
brew upgrade --cask builtwith-intent/intent/intent-app
```

This README names no version. `brew info builtwith-intent/intent/intent` reads the version from the formula.

## Moving from the old tap

This tap was `matthewsinclair/intent` before it moved to the builtwith-intent org. GitHub sends the old address to this repository. Do not keep both taps, because each one holds a formula named `intent`. To move an install, follow [Moving to the builtwith-intent tap](https://github.com/builtwith-intent/intent/blob/main/docs/install.md#moving-to-the-builtwith-intent-tap).

## Platforms

- macOS on Apple silicon.
- Linux on x86_64 and aarch64. The binaries are static, built against musl.

There is no build for an Intel Mac. On another platform, build Intent [from source](https://github.com/builtwith-intent/intent/blob/main/docs/install.md#from-source).

## What the formula installs

Each release has one archive for each platform: `intent-aarch64-apple-darwin.tar.gz`, `intent-x86_64-unknown-linux-musl.tar.gz` and `intent-aarch64-unknown-linux-musl.tar.gz`. Each archive holds `intent` (the CLI), `intentd` (the daemon) and the support tree. The support tree holds the templates, hooks, rule library and skills that the CLI reads and runs.

The formula puts the archive in the keg's `libexec`, and links `intent` and `intentd` into `bin`. The CLI finds the support tree from its own location, so the tree must be in the keg beside the binary. Homebrew does not link `libexec` into the shared prefix.

On macOS, both binaries are Developer ID signed and notarised by Apple (Geodica Pty Ltd, team `76BQL8L47U`). A bare Mach-O binary cannot hold a notarisation ticket, so `stapler validate` reports no ticket. Gatekeeper checks the ticket online.

## The daemon is optional

The CLI does its work in its own process, unless you pass `--daemon`. Two commands need a running `intentd`: `intent graphql` and `intent browse`. `intent daemon start`, `status`, `stop` and `restart` control the daemon. On a Mac, the formula's service keeps the daemon running under launchd:

```sh
brew services start builtwith-intent/intent/intent
```

The service writes the daemon's output to `intentd.log` and `intentd.err.log` under `~/.local/state/intent`. `intent daemon logs` reads these files. Run `intent bootstrap` once before the first `brew services start`, because it makes that directory.

## Do not edit the formula or the cask

devbin's `formula` built-in renders `Formula/intent.rb` and `Casks/intent-app.rb` from the templates under `packaging/homebrew/` in Intent's repository. It reads each `sha256` from the release's `SHA256SUMS`. Each release replaces both files, so a hand edit here does not last. To report a fault, open an [issue](https://github.com/builtwith-intent/intent/issues).

## Licence

Intent is MIT licensed. See the [main repository](https://github.com/builtwith-intent/intent).

(C) hello@matthewsinclair.com

# LanDen Labs Homebrew Tap

Homebrew casks for LanDen Labs macOS apps, desktop widgets and command-line tools.

## Apps and desktop widgets

| Cask | App |
|------|-----|
| `mac-net-tool` | [MacNetTool](https://github.com/landenlabs/mac-net-tool): Wi-Fi and network inspector (nearby routers, channels, interfaces) |
| `mac-widget-battery` | [MacWidgetBattery](https://github.com/landenlabs/mac-widget-battery): laptop and Bluetooth device battery levels |
| `mac-widget-perf`  | [MacWidgetPerf](https://github.com/landenlabs/mac-widget-perf): live CPU, disk and network strip charts |
| `mac-widget-time`  | [MacWidgetTime](https://github.com/landenlabs/mac-widget-time): world clock for multiple cities |
| `mac-widget-timer` | [MacWidgetTimer](https://github.com/landenlabs/mac-widget-timer): countdown timers, stopwatches and alarms |

## Command-line tools

| Cask | Tool |
|------|------|
| `lldu` | [lldu](https://github.com/landenlabs/lldu): disk space used by each directory |
| `lldupdir` | [lldupdir](https://github.com/landenlabs/lldupdir): find duplicate files and optionally delete them |
| `llrename` | [llrename](https://github.com/landenlabs/llrename): rename files and directories |
| `llreplace` | [llreplace](https://github.com/landenlabs/llreplace): search and replace text in files |

Each tool cask installs the release `.pkg`, which puts a universal (Apple silicon + Intel)
binary in `/usr/local/bin`. The installer runs as root, so `brew install` asks for your
password. The tools need macOS 15 (Sequoia) or later.

## Install

```
brew tap landenlabs/tap
brew trust --tap landenlabs/tap
brew install --cask mac-net-tool
brew install --cask mac-widget-battery
brew install --cask mac-widget-perf
brew install --cask mac-widget-time
brew install --cask mac-widget-timer
brew install --cask lldu lldupdir llrename llreplace
```

Homebrew 7+ requires you to trust third-party taps. Without `brew trust`, the install
still works, but Homebrew then hides the apps from `brew list`, `brew outdated` and
`brew upgrade`.

Upgrade with `brew upgrade --cask`. Remove with `brew uninstall --cask mac-widget-time`.
Add `--zap` to also delete the app's settings.

The apps are ad-hoc signed, not notarized by Apple. Each widget cask removes the download
quarantine flag after install, so Gatekeeper doesn't block the first launch. The tool pkgs
are unsigned and their binaries ad-hoc signed; `brew uninstall --cask lldu` deletes the
binary and its package receipt.

## List and inspect

`brew list` doesn't accept wildcards, so filter its output with `grep`.

Installed apps:

```
brew list --cask | grep mac-widget
brew list --cask --versions | grep mac-widget
```

All apps the tap offers, installed or not:

```
brew search /mac-widget/
brew tap-info landenlabs/tap
```

One app's details (version, install state, artifacts):

```
brew info --cask mac-widget-timer
```

Check for updates:

```
brew outdated --cask | grep mac-widget
```

These commands only show the apps after `brew trust --tap landenlabs/tap`.

## Maintainer: releasing a new version

1. In the app repo, bump `VERSION`, commit, then tag and push:
   ```
   git tag v6.12.01
   git push origin v6.12.01
   ```
   The repo's `release.yml` workflow runs `Packaging/make_dist.sh` and publishes
   `<App>-v<version>.dmg`, `.zip` and `.sha256` files to a GitHub Release.
2. When the release exists, update the cask here:
   ```
   scripts/update-cask.sh mac-widget-time
   ```
   This reads the version and sha256 from the latest release. It also works for the tool
   casks (`scripts/update-cask.sh lldu`); their tag workflow (`build.yml`) publishes
   `<tool>-<version>-macos.pkg`, and the script hashes that file.
3. Check it, then commit and push:
   ```
   brew audit --cask --strict landenlabs/tap/mac-widget-time
   brew install --cask landenlabs/tap/mac-widget-time
   git commit -am "mac-widget-time 6.12.01"
   git push
   ```

Note: for `brew tap landenlabs/tap` to work, the GitHub repo must be named
`landenlabs/homebrew-tap`. Homebrew adds the `homebrew-` prefix itself.

# Piotr-Brzeski/homebrew-tap

Homebrew tap for [DisplayControl](https://brzeski.net/displaycontrol/),
a menu bar app for enabling and disabling displays.

Requirements: Mac with Apple Silicon (M1 or later), macOS 26 or later.

## Install

```sh
brew install --cask piotr-brzeski/tap/displaycontrol
```

DisplayControl runs in the menu bar only. It has no Dock icon.

If you don't have Homebrew yet, see [brew.sh](https://brew.sh).

## Update

```sh
brew update && brew upgrade --cask displaycontrol
```

DisplayControl tells you when a new version is available.
It quits during the update. Start it again afterwards, or it will start
at your next login if "Run at login" is enabled.

## Switch from a manual install

If you installed DisplayControl by downloading the zip file, let Homebrew
take over the existing copy:

```sh
brew install --cask --adopt piotr-brzeski/tap/displaycontrol
```

`--adopt` only works when the installed version matches the cask.
If it doesn't, replace the existing copy with `--force` instead.

## Uninstall

```sh
brew uninstall --cask displaycontrol
```

To also remove the app's settings:

```sh
brew uninstall --zap --cask displaycontrol
```

## Other download options

The app can also be downloaded directly from
[brzeski.net/displaycontrol](https://brzeski.net/displaycontrol/).

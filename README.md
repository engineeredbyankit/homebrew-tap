# homebrew-tap

My apps for [Homebrew](https://brew.sh). Right now that's one, [FlacDeck](https://engineeredbyankit.in/app/flacdeck/), a free FLAC and hi-res music player for the Mac. Its code is in [engineeredbyankit/flacdeck](https://github.com/engineeredbyankit/flacdeck).

## Install FlacDeck

You need a Mac with Apple silicon and macOS 14 or later.

```sh
brew install --cask engineeredbyankit/tap/flacdeck
```

Homebrew asks if you trust it, because it isn't from Homebrew's own list. Press `y`.

The first time, macOS won't open FlacDeck because it isn't notarized by Apple. Go to System Settings → Privacy & Security, scroll down and click Open Anyway. After that it opens normally, and it updates itself.

If you already have FlacDeck from the DMG, add `--adopt`. Homebrew then takes over the one in your Applications folder, and your library, playlists and settings stay as they are.

```sh
brew install --cask --adopt engineeredbyankit/tap/flacdeck
```

## Remove it

```sh
brew uninstall --cask flacdeck
```

Your playlists, listening history, saved lyrics and settings stay on the Mac. If you add `--zap`, they go to the Trash too. Your music files aren't touched.

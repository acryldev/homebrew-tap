# ACRYL Homebrew tap

The `acryl` formula is in Homebrew's main list: <https://formulae.brew.sh/formula/acryl>.

```sh
brew install acryl
acryl          # ACRYL Control Center: pick terminal, window or browser
acryl --gui    # straight to the desktop window; "Add to Applications" from there
brew upgrade acryl
```

The formula installs the `acryl` command from npm (MIT, source at https://github.com/acryldev/acryl). No Gatekeeper prompt: nothing is
browser-downloaded. Other ways: `curl -fsSL https://acryl.dev/install.sh | bash` (the app itself), or `npx acryl@latest`.

This tap is no longer the install path; use Homebrew's main list above.

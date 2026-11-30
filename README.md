# Homebrew tap for Herdr Software Factory

Install the prebuilt Factory bundle for macOS or Linux with Homebrew.

```sh
brew tap khaiql/factory
brew install --cask khaiql/factory/factory
factory --version
```

The macOS binary is unnotarized. If Gatekeeper blocks the first launch, you
can approve this binary in System Settings → Privacy & Security → Open Anyway
and retry. See [Apple's instructions](https://support.apple.com/en-us/102445).

Run `factory install` on machines that use Herdr to run workers. This links
the installed bundle into Herdr. Re-run it after upgrading because Herdr
registers the bundle's versioned path.

## Updating Factory

Update the Homebrew tap and upgrade the Factory cask:

```sh
brew update
brew upgrade --cask khaiql/factory/factory
```

Then relink the bundle to Herdr:

```sh
factory install
```

Re-run `factory install` after every Factory upgrade so Herdr registers the
new versioned bundle path.

For manual installation, download the archive for your platform and
`checksums.txt` from [GitHub Releases](https://github.com/khaiql/homebrew-factory/releases).
Installation and usage guides are included in each bundle.

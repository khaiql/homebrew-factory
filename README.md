# Homebrew tap for Herdr Software Factory

Use a GitHub account with access to this tap and the
[release repository](https://github.com/khaiql/herdr-software-factory).
Configure an SSH key for GitHub and sign in with GitHub CLI (`gh auth login`).

```sh
brew tap khaiql/factory git@github.com:khaiql/homebrew-factory.git
brew install khaiql/factory/factory
factory --version
```

Run `factory install` on machines that use Herdr to run workers. This links
the installed bundle into Herdr. Re-run it after upgrading because Herdr
registers the bundle's versioned path.

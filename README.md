# RugSnare for Homebrew

Install [RugSnare 1.10.1](https://github.com/Paraphern/rugsnare/releases/tag/v1.10.1) on macOS or Linux with Homebrew.

```sh
brew install paraphern/rugsnare/rugsnare
rugsnare --version
```

The formula checks the SHA-256 of the npm archive before installing the CLI. Homebrew supplies Node.js and npm. Installation requires no npm account.

## Upgrade an existing installation

Before upgrading, keep a copy of the previous executable and back up your trusted project, keys and checkpoints. Read the [migration and rollback guide](https://github.com/Paraphern/rugsnare/blob/v1.10.1/product/MIGRATION.md) before refreshing pins.

```sh
brew update
brew upgrade paraphern/rugsnare/rugsnare
rugsnare --version
```

## Verify the published archive

Run these commands in an empty directory. The installed CLI checks the downloaded npm archive using Sigstore provenance by default. This check needs network access and a recent npm CLI. Base is optional. No wallet is needed.

```sh
curl -fsSLO https://registry.npmjs.org/rugsnare/-/rugsnare-1.10.1.tgz
rugsnare verify rugsnare-1.10.1.tgz --version 1.10.1
```

[CLI quick start](https://rugsnare.com/#start) · [Verification guide](https://github.com/Paraphern/rugsnare/blob/v1.10.1/docs/release-verification-1.10.1.md) · [Installation tests](https://github.com/Paraphern/homebrew-rugsnare/actions/workflows/install.yml)

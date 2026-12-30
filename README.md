# Kition for Homebrew

Install [Kition Desktop](https://kition.ai) on a Mac with macOS 13.3 or later, Apple silicon or Intel:

```sh
brew install --cask KitionAI/tap/kition
```

Kition updates itself. To update it with Homebrew instead:

```sh
brew upgrade --cask --greedy kition
```

To remove it:

```sh
brew uninstall --cask kition
```

`brew uninstall --cask --zap kition` also moves its settings, caches and logs to the Trash. The files in
your workspaces stay where they are.

The installers are those of the [Kition releases](https://github.com/KitionAI/kition/releases). Please
report a problem in [KitionAI/kition](https://github.com/KitionAI/kition/issues).

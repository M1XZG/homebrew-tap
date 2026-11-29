# M1XZG Homebrew Tap

Homebrew requires explicit trust before loading a formula from a third-party
tap. Trust this formula, then install it:

```sh
brew trust --formula m1xzg/tap/docktop
brew install m1xzg/tap/docktop
```

This formula builds docktop from its checksummed v1.0.0 source archive. Go is
installed as a build dependency; it is not needed to run docktop. Live Docker
monitoring requires the Docker CLI and a reachable Docker Engine. On Linux,
runC is also supported.

The formula's test starts docktop's simulated dashboard snapshot. It needs no
Docker Engine or runC installation.

Upstream project: https://github.com/M1XZG/docktop

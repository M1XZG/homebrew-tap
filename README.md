# M1XZG Homebrew Tap

Install the stable docktop release with:

```sh
brew install m1xzg/tap/docktop
```

This formula builds docktop from its checksummed v1.0.0 source archive. Go is
installed as a build dependency; it is not needed to run docktop. Live Docker
monitoring requires the Docker CLI and a reachable Docker Engine. On Linux,
runC is also supported.

The formula's test starts docktop's simulated dashboard snapshot. It needs no
Docker Engine or runC installation.

Upstream project: https://github.com/M1XZG/docktop

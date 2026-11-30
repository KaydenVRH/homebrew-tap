# KaydenVRH/homebrew-tap

```sh
brew install kaydenvrh/tap/kshell     # then: kshell setup
brew install kaydenvrh/tap/lwp
brew install kaydenvrh/tap/yt-tui
```

| Formula | |
|---|---|
| [kshell](https://github.com/KaydenVRH/kshell) | A scriptable desktop shell for macOS: bars, launchers, panels and animated workspaces over AeroSpace |
| [lwp](https://github.com/KaydenVRH/lwp) | Live wallpapers for macOS: looping videos and Metal shader skies |
| [yt-tui](https://github.com/KaydenVRH/yt-tui) | Search and watch YouTube in the terminal, with real video |

If Homebrew says the tap isn't trusted, trust just these formulas:

```sh
brew trust --formula kaydenvrh/tap/kshell kaydenvrh/tap/lwp kaydenvrh/tap/yt-tui
```

Each installs a universal binary (Apple silicon and Intel) from the project's
GitHub release; nothing is compiled, and nothing is quarantined by Gatekeeper.
`--HEAD` builds from source instead.
From source, kshell builds with the Command Line Tools' Swift (Xcode isn't
needed); lwp and yt-tui need Rust.

kshell is signed on your Mac with a certificate `kshell setup` makes, so the
permissions you grant it (Screen Recording, Accessibility, Calendar) survive
upgrades.

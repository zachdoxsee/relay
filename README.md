# Relay

Three tools for running several Claude accounts and handing work around:

| | What it does |
|---|---|
| [Akimbo](akimbo) | Several Claude accounts side by side, with an overview of every window, its usage and its time left. Hold ⌥Tab to switch. |
| [Pass](pass) | Hand work to another of your accounts, or to another person's account, and get it back. |
| [ETA](eta) | Realistic time and usage estimates, learned from your own Claude Code history. |

Each one is its own project and installs alone. Relay keeps them together and installs them in one go.

## Install

```bash
git clone --recurse-submodules https://github.com/zachdoxsee/relay.git
cd relay && ./install.sh
```

To install only some: `./install.sh akimbo eta`.

Everything runs on your Mac. Keep this folder: Akimbo runs from it.

## Update

```bash
git pull && git submodule update --init --remote && ./install.sh
```

The design is in [docs/design.md](docs/design.md).

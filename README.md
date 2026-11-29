# Enclo for Homebrew

Enclo gives an AI agent harness sandboxes on your own machine. Each sandbox
is a microVM running Alpine Linux, so Claude Code or Codex can clone a
repository, install packages and run code with no access to your files.

This tap installs it on an Apple Silicon Mac.

## Set it up with your agent

Copy this and give it to your coding agent. It is written for Claude Code and
Codex, and for any other agent that can run shell commands.

```text
Install enclo, a local microVM sandbox, and connect yourself to it. It adds the Homebrew tap nsttt/enclo and one cask from it, the formulae libkrun, erofs-utils and e2fsprogs with the formulae they depend on, files under ~/.enclo, and one `enclo mcp` MCP server entry in each coding agent's user settings.

1. Run `uname -sm` and `command -v brew`. Unless they print `Darwin arm64` and a path, stop and say which is missing: an Apple silicon Mac or Homebrew.
2. Run `brew install nsttt/enclo/enclo`.
3. Run `enclo setup`. It boots a sandbox to check the install and prints each registration command it runs. If none is for you, run `enclo setup --print`, show me the entry and add nothing yourself.
4. Run `enclo run "echo hello"`. It must print `hello`.

If a step fails, stop, run `enclo doctor` if enclo is installed, and show me the command and all output. Never use sudo, install Homebrew, hand-edit config files, build from source, install from another source, or work around a failure. If your shell sandbox blocks a command, ask before running it unsandboxed.

Report what setup checked and registered. Then tell me to start a new session, where the sandbox tools load.
```

## Set it up by hand

```sh
brew install nsttt/enclo/enclo
enclo setup
```

`enclo setup` boots a sandbox to check the machine, then registers the
`enclo mcp` server with Claude Code and Codex, whichever it finds. It needs no
sudo, no token and no password. Start a new agent session afterwards, so the
sandbox tools load. Then ask your agent for a sandbox in plain words:

```text
Clone https://github.com/pypa/sampleproject in a sandbox and run its tests.
```

## What the install does

- It installs the formulae `libkrun`, `erofs-utils` and `e2fsprogs` with the
  formulae they depend on, and downloads one enclo release from this
  repository's releases, checked against the SHA-256 in the cask.
- It downloads Alpine Linux's root filesystem from Alpine, checks it against
  a pinned SHA-256, and builds the guest image from it. The release itself
  holds no part of Alpine.
- It removes the quarantine attribute from enclo's own files. The release is
  signed ad hoc and Apple has not notarized it, and macOS refuses to run a
  quarantined file that is not notarized. So you are trusting this tap and
  the checksum in it, as you would with a formula from any tap.

Nothing runs in the background. Until you run `enclo`, nothing is written
outside Homebrew's own directories: its prefix, its download cache and its
trust file in `~/.homebrew`.

## Upgrade and undo

```sh
brew upgrade enclo
```

```sh
enclo setup --remove
enclo rm --all
brew uninstall enclo
brew untap nsttt/enclo
```

`enclo setup --remove` takes out the server entries that setup added, and
`enclo rm --all` deletes your sandboxes, which live in `~/.enclo`. Run
`brew uninstall --zap enclo` in place of `brew uninstall enclo` to move that
directory to the Trash as well.

## Limits

- Apple Silicon Macs only. There is no Linux package yet.
- The guest is Alpine Linux, with musl, so binaries built for glibc do not
  run as they are. Docker and other container runtimes do not work inside a
  sandbox.
- A sandbox stays up between commands and shuts down after 15 minutes with
  no command running. Files and installed packages always stay, and
  background processes stay while it is up.
- Release 0.1.0 has been installed and run on two Macs, an M1 Max and an M4
  Max, both with macOS 27. Release 0.2.0 has been tested from its tarball on
  the M1 Max, and not yet through `brew upgrade`.

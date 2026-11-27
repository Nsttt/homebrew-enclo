# Enclo for Homebrew

Enclo runs sandboxes for AI agent harnesses in microVMs on your own machine.

No release is published yet. This tap holds no formula, and nothing below
installs today. It describes how setup will work once a release exists.

## Set it up with your agent

Copy this and give it to your coding agent. It is written for Claude Code and
Codex, and for any other agent that can run shell commands.

```text
Install enclo, a local microVM sandbox, and connect yourself to it. It adds a Homebrew package, files under ~/.enclo, and one `enclo mcp` MCP server entry in each coding agent's user settings.

1. Run `uname -sm` and `command -v brew`. Unless they print `Darwin arm64` and a path, stop and say which is missing: an Apple silicon Mac or Homebrew.
2. Run `brew install nsttt/enclo/enclo`. If brew finds no formula by that name, stop and say enclo has no release yet.
3. Run `enclo setup`. It prints each registration command it runs. If none is for you, run `enclo setup --print`, show me the entry and add nothing yourself.
4. Run `enclo run alpine -- echo hello`. Its output must include `hello`.

If a step fails, stop, run `enclo doctor` if enclo is installed, and show me the command and all output. Never use sudo, install Homebrew, hand-edit config files, build from source, install from another source, or work around a failure. If your shell sandbox blocks a command, ask before running it unsandboxed.

Report what setup registered, warned about, and said confines a sandbox. Then tell me to start a new session, where the sandbox tools load.
```

Until the first release, an agent given this stops at step 2 and tells you
that enclo has no release yet.

## Set it up by hand

```sh
brew install nsttt/enclo/enclo
enclo setup
```

Apple silicon only. `enclo setup` checks the machine and registers the
`enclo mcp` server with the agents it finds. It needs no sudo, no token and no
password. Start a new agent session afterwards, so the sandbox tools load.

## Undo

```sh
enclo setup --remove
brew uninstall enclo
```

`enclo setup --remove` takes out the server entries that setup added.

cask "enclo" do
  version "0.5.1"
  sha256 "813e0c68dfcffbe17ef978e74dedc44d2b0d6ce934b870d3b8e58eaf3dfad80f"

  url "https://github.com/Nsttt/homebrew-enclo/releases/download/v#{version}/enclo-#{version}-darwin-arm64.tar.gz"
  name "Enclo"
  desc "MicroVM sandboxes for AI agent harnesses such as Claude Code and Codex"
  homepage "https://enclo.nstlopez.com"

  depends_on arch: :arm64
  depends_on :macos

  binary "enclo-#{version}-darwin-arm64/bin/enclo"

  postflight_steps do
    # The release is signed ad hoc and not notarized, so macOS would refuse
    # to run it while it carries the quarantine mark Homebrew gives a cask.
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{staged_path}}/enclo-{{version}}-darwin-arm64"]
  end

  zap trash: "~/.enclo"

  caveats <<~EOS
    Connect Claude Code and Codex, then start a new session of your harness:
      enclo setup

    Before `brew uninstall enclo`, remove what enclo added to your
    harnesses and your sandboxes:
      enclo uninstall
  EOS
end

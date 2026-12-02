cask "enclo" do
  version "0.4.0"
  sha256 "6d4f964578aa7ddaf63084df87852b753633e7a13aa7b48e66dd5046f3b4466b"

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

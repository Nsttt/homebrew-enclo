cask "enclo" do
  version "0.2.0"
  sha256 "3080a57bbc35b66084a0fd8d6f8442d53cf42ec8653476f6228d5a87e386d92b"

  url "https://github.com/Nsttt/homebrew-enclo/releases/download/v#{version}/enclo-#{version}-darwin-arm64.tar.gz"
  name "Enclo"
  desc "MicroVM sandboxes for AI agent harnesses such as Claude Code and Codex"
  homepage "https://github.com/Nsttt/homebrew-enclo"

  depends_on arch: :arm64
  depends_on formula: "e2fsprogs"
  depends_on formula: "erofs-utils"
  depends_on formula: "libkrun"
  depends_on :macos

  binary "enclo-#{version}-darwin-arm64/bin/enclo"

  postflight_steps do
    # The release is signed ad hoc and not notarized, so macOS would refuse
    # to run it while it carries the quarantine mark Homebrew gives a cask.
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{staged_path}}/enclo-{{version}}-darwin-arm64"]
    # The guest's Alpine root image and the disk every sandbox starts from.
    # The release holds neither: Alpine comes from Alpine, checked against a
    # pinned checksum, and the disk is a 64 GiB sparse file.
    run "{{staged_path}}/enclo-{{version}}-darwin-arm64/libexec/enclo/mkimage.sh",
        args:           ["all",
                         "{{HOMEBREW_PREFIX}}/opt/erofs-utils/bin/mkfs.erofs",
                         "{{HOMEBREW_PREFIX}}/opt/e2fsprogs/sbin/mke2fs",
                         "{{staged_path}}/enclo-{{version}}-darwin-arm64/libexec/enclo"],
        network_access: true
  end

  zap trash: "~/.enclo"

  caveats <<~EOS
    Connect Claude Code and Codex, then start a new session of your harness:
      enclo setup

    Before `brew uninstall enclo`, take the entries out of your harnesses
    again and remove your sandboxes, which are kept in ~/.enclo:
      enclo setup --remove
      enclo rm --all
  EOS
end

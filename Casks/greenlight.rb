# Homebrew cask for the aglose/homebrew-tap tap: brew tap aglose/tap, brew trust aglose/tap (Homebrew 7
# loads casks only from trusted taps), then brew install --cask greenlight.
# .github/workflows/release.yml (job `tap`) fills in the version and the two macOS archives' checksums
# from the release's checksums.txt (tools/release/homebrew-cask.sh) and pushes the result to the
# tap as Casks/greenlight.rb; this copy is the template. Each SHA256_<target> placeholder becomes the
# checksum of greenlight-<target>.tar.gz.
# A cask rather than a formula: Homebrew installs a bottle-less formula only with up-to-date Command
# Line Tools, even one that only copies a prebuilt binary. Linux: scripts/install.sh.
cask "greenlight" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.2"
  sha256 arm:   "ad07b73a106ccdb6bc6790dd2b55dc5c40911b9c650b1973bfd5985a2afb1301",
         intel: "c75a8b89b3e9cb9b9fb2686d40b3ecb76eb051e30f8bbca492890cc649cbcb3a"

  url "https://github.com/aglose/greenlight/releases/download/v#{version}/greenlight-#{arch}-apple-darwin.tar.gz"
  name "greenlight"
  desc "Detekt, Android lint and ktlint rules for Kotlin in one fast binary"
  homepage "https://github.com/aglose/greenlight"

  binary "greenlight"

  # The binary is not notarized (only ad-hoc signed by the linker): while it carries the download's
  # quarantine flag, macOS kills it at launch (SIGKILL, exit 137, no output at all).
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "."], chdir: ".", writable_paths: ["."]
  end
end

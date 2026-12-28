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

  version "1.0.1"
  sha256 arm:   "e0d9ad80ce102f27c28620cc1efe765ba527392ffb8c91e3504497db92a44f42",
         intel: "9cf1dadd89cf2ce588ca8521b0eb39c29e617d243a432017a1536df2f6c04773"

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

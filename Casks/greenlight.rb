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

  version "0.3.1"
  sha256 arm:   "8d58057d1f3198f9a2970a7e5be0380a130bb9f3dfed261a0fbbc2cdde4225a9",
         intel: "c24fc827b0408b72a1ab82bd10f8c40204dc46620d505e426ce0585bea0892e8"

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

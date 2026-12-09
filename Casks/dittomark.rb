# Homebrew cask for the aglose/homebrew-tap tap: brew tap aglose/tap, brew trust aglose/tap (Homebrew 7
# loads casks only from trusted taps), then brew install --cask dittomark.
# .github/workflows/release.yml (job `tap`) fills in the version and the two macOS archives' checksums
# from the release's checksums.txt (tools/release/homebrew-cask.sh) and pushes the result to the
# tap as Casks/dittomark.rb; this copy is the template. Each SHA256_<target> placeholder becomes the
# checksum of dittomark-<target>.tar.gz.
# A cask rather than a formula: Homebrew installs a bottle-less formula only with up-to-date Command
# Line Tools, even one that only copies a prebuilt binary. Linux: scripts/install.sh.
cask "dittomark" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.3"
  sha256 arm:   "c0a2bfbe6ed8d402e7c99093be8dda90f6bb5759370e9285309a4549db45a89b",
         intel: "5cee87f6671b9d8d138dc635d6c266d84a6ffc2dc78b4742024bc57edef048c2"

  url "https://github.com/aglose/dittomark/releases/download/v#{version}/dittomark-#{arch}-apple-darwin.tar.gz"
  name "dittomark"
  desc "Detekt, Android lint and ktlint rules for Kotlin in one fast binary"
  homepage "https://github.com/aglose/dittomark"

  binary "dittomark"

  # The binary is not notarized (only ad-hoc signed by the linker): while it carries the download's
  # quarantine flag, macOS kills it at launch (SIGKILL, exit 137, no output at all).
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "."], chdir: ".", writable_paths: ["."]
  end
end

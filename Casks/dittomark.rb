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

  version "0.1.2"
  sha256 arm:   "29cd9f243727d4182822da06dfd65084ce4e92ef8e7987132f0abb6efc8c29a0",
         intel: "a031210fe526f9fb4830c4a1f9fab4b36dcdfab1ac4f22e7942a888052568a25"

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

# Homebrew formula template for `ship` (nightly channel).
# Moved here from kula-app/ship per the publisher design migration. Rendered by
# .github/workflows/_homebrew.yml when channel=nightly and PR'd to
# kula-app/homebrew-tap.
#
# Unlike the old rolling `latest` GitHub release, the registry serves each
# nightly at a version-pinned, immutable path; `version` is derived from the
# commit timestamp so `brew upgrade` always treats a newer build as an upgrade.
class ShipNightly < Formula
  desc "CLI for Shipable app deployment workflows (nightly)"
  homepage "https://github.com/kula-app/ship"
  version "2026.12.30.121450"

  on_macos do
    on_arm do
      url "https://packages.kula.app/ship/bin/v2026.12.30.121450/ship-darwin-arm64"
      sha256 "9c94e978212a84bee08ae4fd8b6d3a622990ea67a89570efceca6e5549c88574"
    end
    on_intel do
      url "https://packages.kula.app/ship/bin/v2026.12.30.121450/ship-darwin-amd64"
      sha256 "a9f4ba43c3483116322be2621f4eef35ed5dd9695b402b81602160fdef58aa92"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.kula.app/ship/bin/v2026.12.30.121450/ship-linux-arm64"
      sha256 "c4336ca433473e2a7b43ca27914da609bcc57c55032924b88e5c724855409e37"
    end
    on_intel do
      url "https://packages.kula.app/ship/bin/v2026.12.30.121450/ship-linux-amd64"
      sha256 "369c08ff4b546fbc068256d6a6f7b30eeea6ae7fc5b0bc10e9cb3fe43f4c7395"
    end
  end

  # Installs the same `ship` binary as the stable formula, so the two channels
  # cannot be linked at the same time. Switch channels by uninstalling one and
  # installing the other.
  conflicts_with "ship", because: "both install a ship binary"

  def install
    binary = Dir["ship-*"].first
    bin.install binary => "ship"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ship --version")
  end
end

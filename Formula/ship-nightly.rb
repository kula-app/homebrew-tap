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
  version "2026.12.14.015550"

  on_macos do
    on_arm do
      url "https://packages.kula.app/ship/bin/v2026.12.14.015550/ship-darwin-arm64"
      sha256 "4d1c3bc6f3a945bc9b50b1a67a47571cd4b81e718e38a6c4ca738116277d8d83"
    end
    on_intel do
      url "https://packages.kula.app/ship/bin/v2026.12.14.015550/ship-darwin-amd64"
      sha256 "d39abdeab60cd60b7d7cc1aba2c9d5003e950f1b90afc331ac07264036becf59"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.kula.app/ship/bin/v2026.12.14.015550/ship-linux-arm64"
      sha256 "25c5cab6864235efc303def7fd5f67f96f4430e1d846ebd8ebace758ac14a44b"
    end
    on_intel do
      url "https://packages.kula.app/ship/bin/v2026.12.14.015550/ship-linux-amd64"
      sha256 "a5a7584022a2e3ea9ffdfb1aacca7670207c8229f0660e384683f0214e709cad"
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

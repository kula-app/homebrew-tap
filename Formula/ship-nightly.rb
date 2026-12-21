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
  version "2026.12.21.004811"

  on_macos do
    on_arm do
      url "https://packages.kula.app/ship/bin/v2026.12.21.004811/ship-darwin-arm64"
      sha256 "78c556002817b85fd419bee8f20a5cb3e0ba391a884e5830e42c0777ef819f38"
    end
    on_intel do
      url "https://packages.kula.app/ship/bin/v2026.12.21.004811/ship-darwin-amd64"
      sha256 "9e24d7985d3649daa75c8973db0f4231f53e7165ba89f38004482e2e4d42c1ae"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.kula.app/ship/bin/v2026.12.21.004811/ship-linux-arm64"
      sha256 "980357533a958c048d8628d4e1991fef2f616c5e84b0c8ca87feacbc134292d6"
    end
    on_intel do
      url "https://packages.kula.app/ship/bin/v2026.12.21.004811/ship-linux-amd64"
      sha256 "59ca77af01f87131821564b8143f4575819afcc389dc56915d27b0d04be9e0fc"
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

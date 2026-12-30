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
  version "2026.12.30.122102"

  on_macos do
    on_arm do
      url "https://packages.kula.app/ship/bin/v2026.12.30.122102/ship-darwin-arm64"
      sha256 "5eec804afafe57e1b8705fdb0f6dff02d991955458bc6fa19a998e3b3b2b0cbf"
    end
    on_intel do
      url "https://packages.kula.app/ship/bin/v2026.12.30.122102/ship-darwin-amd64"
      sha256 "cbdc08a5935fc2e65a1efc242942768f60697a2ca6b8e56a74761a67ac1b13e1"
    end
  end

  on_linux do
    on_arm do
      url "https://packages.kula.app/ship/bin/v2026.12.30.122102/ship-linux-arm64"
      sha256 "32fd16e017143b8633e07ec7ad31f37e4bac3d9fc8cd8aac0b3819c4bb51fa45"
    end
    on_intel do
      url "https://packages.kula.app/ship/bin/v2026.12.30.122102/ship-linux-amd64"
      sha256 "1e687d64f5a073b4aec5ef7356fe3b34948dbe1afd501a076a9e89a44341bd07"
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

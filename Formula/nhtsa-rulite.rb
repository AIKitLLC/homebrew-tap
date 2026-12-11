# Homebrew formula for the nhtsa-rulite CLI.
#
# Status (2026-12-11): the v0.1.0-rulite release is a PRE-RELEASE whose
# tag targets the head of AIKitLLC/nhtsa-edge-api PR #69. The URL and
# sha256 below are the real published asset and its checksum from the
# release's SHA256SUMS file. The formula becomes a stable install when
# PR #69 merges and the release is promoted.
class NhtsaRulite < Formula
  desc "Offline VIN decoder lookups over the NHTSA vPIC dataset as a rulite snapshot"
  homepage "https://github.com/AIKitLLC/nhtsa-edge-api"
  url "https://github.com/AIKitLLC/nhtsa-edge-api/releases/download/v0.1.0-rulite/nhtsa-rulite-linux-x86_64"
  version "0.1.0"
  sha256 "7e4473c8e6d00777be09973080412a79b456e338593471b4bd1ada2ee541c8e2"
  license "MIT"

  # The published asset is a Linux x86_64 binary.
  depends_on :linux

  def install
    bin.install "nhtsa-rulite-linux-x86_64" => "nhtsa-rulite"
  end

  test do
    assert_match "usage: nhtsa-rulite", shell_output("#{bin}/nhtsa-rulite 2>&1", 2)
  end
end

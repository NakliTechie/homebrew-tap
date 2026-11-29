# Homebrew formula for the Menagerie relay.
# Installs the prebuilt binary from the GitHub release — no Go toolchain needed.
# Because Homebrew downloads via curl, the binary is never quarantined, so it
# runs on macOS without any Gatekeeper / `xattr` step.
class MenagerieRelay < Formula
  desc "Relay for Menagerie, the browser-native console for fleets of coding agents"
  homepage "https://github.com/NakliTechie/menagerie"
  version "0.6.2"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/NakliTechie/menagerie/releases/download/relay-v0.6.2/menagerie-relay-darwin-arm64"
      sha256 "b73b49c84575e419d9759cc168b2453b7f20438fac512a32ae2e8aa65046379a"
    end
    on_intel do
      url "https://github.com/NakliTechie/menagerie/releases/download/relay-v0.6.2/menagerie-relay-darwin-amd64"
      sha256 "83f41651e79f908b1004bbac00b168279d72e0278348587fe277729910fb8935"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NakliTechie/menagerie/releases/download/relay-v0.6.2/menagerie-relay-linux-arm64"
      sha256 "c61140e7e8dcaeab1d7c6e70af9e4331028b1d9671ab49c0dd8385d28d38737e"
    end
    on_intel do
      url "https://github.com/NakliTechie/menagerie/releases/download/relay-v0.6.2/menagerie-relay-linux-amd64"
      sha256 "8fa022d543c2d1ed12311069b3c87faf14bf31ffb8ad1260495c5aeda2cc0cfe"
    end
  end

  def install
    # The release asset is named per-platform; install it as `menagerie-relay`.
    bin.install Dir["menagerie-relay-*"].first => "menagerie-relay"
  end

  test do
    assert_match "menagerie-relay", shell_output("#{bin}/menagerie-relay --help 2>&1")
  end
end

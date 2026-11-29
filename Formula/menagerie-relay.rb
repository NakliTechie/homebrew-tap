# Homebrew formula for the Menagerie relay.
# Installs the prebuilt binary from the GitHub release — no Go toolchain needed.
# Because Homebrew downloads via curl, the binary is never quarantined, so it
# runs on macOS without any Gatekeeper / `xattr` step.
class MenagerieRelay < Formula
  desc "Relay for Menagerie, the browser-native console for fleets of coding agents"
  homepage "https://github.com/NakliTechie/menagerie"
  version "0.6.3"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/NakliTechie/menagerie/releases/download/relay-v0.6.3/menagerie-relay-darwin-arm64"
      sha256 "d4dc77c033eab4770c712b3074c6499ff037c10c254cd99bade306ded4a55b2e"
    end
    on_intel do
      url "https://github.com/NakliTechie/menagerie/releases/download/relay-v0.6.3/menagerie-relay-darwin-amd64"
      sha256 "3ac504564136df601bb2325207cc4b34320455a3e8d1b1dbcc9c6d1986fb7a82"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NakliTechie/menagerie/releases/download/relay-v0.6.3/menagerie-relay-linux-arm64"
      sha256 "15c199ebd0b15b7a704cce4b495d9daf3f7768617f91b977b9f2a7cb401ce007"
    end
    on_intel do
      url "https://github.com/NakliTechie/menagerie/releases/download/relay-v0.6.3/menagerie-relay-linux-amd64"
      sha256 "e8a56aa98fa6c2de5f4704fbb0bbe3d5cca6574a9df06bcdf5d1d6c79a89cb1a"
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

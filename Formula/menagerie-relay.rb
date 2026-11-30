# Homebrew formula for the Menagerie relay.
# Installs the prebuilt binary from the GitHub release — no Go toolchain needed.
# Because Homebrew downloads via curl, the binary is never quarantined, so it
# runs on macOS without any Gatekeeper / `xattr` step.
class MenagerieRelay < Formula
  desc "Relay for Menagerie, the browser-native console for fleets of coding agents"
  homepage "https://github.com/NakliTechie/menagerie"
  version "0.6.4"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/NakliTechie/menagerie/releases/download/relay-v0.6.4/menagerie-relay-darwin-arm64"
      sha256 "42cf73b529a60ed5c192dcc842ddeb79f6508f69b825d00a8dede35c8314b7df"
    end
    on_intel do
      url "https://github.com/NakliTechie/menagerie/releases/download/relay-v0.6.4/menagerie-relay-darwin-amd64"
      sha256 "0746eb4b2f52ddc124b7f4244fe019a91c3c16558fa8d032a5488a680bfa2818"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NakliTechie/menagerie/releases/download/relay-v0.6.4/menagerie-relay-linux-arm64"
      sha256 "932f605ed3ac74c00b70cff1edb063ee2ade635c564c374af305e82d17bc5ad0"
    end
    on_intel do
      url "https://github.com/NakliTechie/menagerie/releases/download/relay-v0.6.4/menagerie-relay-linux-amd64"
      sha256 "d8e0e5ad24c9960f6c995f36ff675af90e0a08eb2cb3b0adc62c62f3f94f56e1"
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

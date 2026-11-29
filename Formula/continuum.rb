# Homebrew formula for Continuum.
# Installs the prebuilt release archive from GitHub — no Go toolchain needed.
# Homebrew fetches with curl, so the binary is never quarantined on macOS.
class Continuum < Formula
  desc "One daemon per machine that owns your terminals and coding agents; the runtime under Menagerie"
  homepage "https://github.com/NakliTechie/continuum"
  version "0.1.0-alpha.4"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/NakliTechie/continuum/releases/download/v0.1.0-alpha.4/continuum_0.1.0-alpha.4_darwin_arm64.tar.gz"
      sha256 "24711dc9130020846eb03d26593c9ac19ffeeab3c4d3d107807d95819cd7ce5a"
    end
    on_intel do
      url "https://github.com/NakliTechie/continuum/releases/download/v0.1.0-alpha.4/continuum_0.1.0-alpha.4_darwin_amd64.tar.gz"
      sha256 "bc2bd691d43daa615125c46df8d14792cab0f1dda7d547da4ba13afc8301d42f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NakliTechie/continuum/releases/download/v0.1.0-alpha.4/continuum_0.1.0-alpha.4_linux_arm64.tar.gz"
      sha256 "a1eb6026afc3cc3668e3081a499cd1d8932af2a183638d882774cf1889c444b2"
    end
    on_intel do
      url "https://github.com/NakliTechie/continuum/releases/download/v0.1.0-alpha.4/continuum_0.1.0-alpha.4_linux_amd64.tar.gz"
      sha256 "1c9a6d1ad0b3398eab392a472cf378747760d811b2cb5567a90a9207f5aaef8a"
    end
  end

  def install
    # The archive also carries a byte-identical `menagerie-relay` copy; it is not
    # installed here because the menagerie-relay formula owns that name.
    # `continuum legacy serve` is the same entry point.
    bin.install "continuum"
  end

  test do
    assert_match "continuum 0.1.0-alpha.4", shell_output("#{bin}/continuum version")
  end
end

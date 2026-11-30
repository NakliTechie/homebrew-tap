# Homebrew formula for Continuum.
# Installs the prebuilt release archive from GitHub — no Go toolchain needed.
# Homebrew fetches with curl, so the binary is never quarantined on macOS.
class Continuum < Formula
  desc "One daemon per machine that owns your terminals and coding agents; the runtime under Menagerie"
  homepage "https://github.com/NakliTechie/continuum"
  version "0.1.0-alpha.5"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/NakliTechie/continuum/releases/download/v0.1.0-alpha.5/continuum_0.1.0-alpha.5_darwin_arm64.tar.gz"
      sha256 "bfa06932a25d122d8841ea6cacff4ab1033aff35f543ddb9b698d9eb324856ca"
    end
    on_intel do
      url "https://github.com/NakliTechie/continuum/releases/download/v0.1.0-alpha.5/continuum_0.1.0-alpha.5_darwin_amd64.tar.gz"
      sha256 "b022669b80f54ca47a5ab430ba2c50f26a646d7bdaea7fbe631702ef865bd271"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NakliTechie/continuum/releases/download/v0.1.0-alpha.5/continuum_0.1.0-alpha.5_linux_arm64.tar.gz"
      sha256 "6a940463cf852cd4a10235fc3b74ee95f2e2a49243d89ea8298454f17704e4d9"
    end
    on_intel do
      url "https://github.com/NakliTechie/continuum/releases/download/v0.1.0-alpha.5/continuum_0.1.0-alpha.5_linux_amd64.tar.gz"
      sha256 "eade4e5758c9474a42568cdb0ab0c55846b15347f3657d8381b7a86d3608516d"
    end
  end

  def install
    # The archive also carries a byte-identical `menagerie-relay` copy; it is not
    # installed here because the menagerie-relay formula owns that name.
    # `continuum legacy serve` is the same entry point.
    bin.install "continuum"
  end

  test do
    assert_match "continuum 0.1.0-alpha.5", shell_output("#{bin}/continuum version")
  end
end

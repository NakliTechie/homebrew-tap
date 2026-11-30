# Homebrew formula for disktree-cli, NakliTechie's fork of tobi/disktree.
# Installs the prebuilt release archive from GitHub — no Rust toolchain needed.
# Homebrew fetches with curl, so the binary is never quarantined on macOS.
class DisktreeCli < Formula
  desc "Disktree without a window: scan to JSON, check and trash paths safely"
  homepage "https://github.com/NakliTechie/disktree"
  version "0.10.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/NakliTechie/disktree/releases/download/cli-v0.10.4/disktree-cli_0.10.4_darwin_arm64.tar.gz"
      sha256 "2dc9dad4a666658bffb9c48a35c271f102bcadffcab94b566865a13940ee5f96"
    end
    on_intel do
      url "https://github.com/NakliTechie/disktree/releases/download/cli-v0.10.4/disktree-cli_0.10.4_darwin_amd64.tar.gz"
      sha256 "b2b73cf0003b8c8b10479c893a95fdcd9d060317d70dde0cc8f6d9d05bc30fe9"
    end
  end

  def install
    bin.install "disktree-cli"
  end

  test do
    assert_match "disktree without a window", shell_output("#{bin}/disktree-cli --help")
    (testpath/"proj/junk").mkpath
    output = shell_output("#{bin}/disktree-cli check --root #{testpath}/proj #{testpath}/proj")
    assert_match "the scanned root cannot be removed", output
  end
end

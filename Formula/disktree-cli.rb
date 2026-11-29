# Homebrew formula for disktree-cli, NakliTechie's fork of tobi/disktree.
# Installs the prebuilt release archive from GitHub — no Rust toolchain needed.
# Homebrew fetches with curl, so the binary is never quarantined on macOS.
class DisktreeCli < Formula
  desc "Disktree without a window: scan to JSON, check and trash paths safely"
  homepage "https://github.com/NakliTechie/disktree"
  version "0.10.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/NakliTechie/disktree/releases/download/cli-v0.10.3/disktree-cli_0.10.3_darwin_arm64.tar.gz"
      sha256 "3e7128bee7b74d44f3e5c57618700cc8871d6b779a8987e231f550e0494389db"
    end
    on_intel do
      url "https://github.com/NakliTechie/disktree/releases/download/cli-v0.10.3/disktree-cli_0.10.3_darwin_amd64.tar.gz"
      sha256 "c2bbf120fb5aaaaa405032303faab9a022fda761b668cf10645fe73d17b943d1"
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

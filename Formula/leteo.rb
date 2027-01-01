# The formula pours the release binary rather than building it.
#
# Homebrew prefers a source build and this is the documented exception: a
# prebuilt archive with a checksum, which is what the release workflow already
# publishes for five targets. Building from source here would mean a Rust
# toolchain and several minutes on a machine that has neither reason.
class Leteo < Formula
  desc "Local-first persistent memory for AI coding agents"
  homepage "https://github.com/asanabrial/leteo"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/asanabrial/leteo/releases/download/v0.8.0/leteo-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "58473f84c11d113bdd9a04fa434838e483c83a1d0c8ceb35a818085d25c50b62"
    end
    on_intel do
      url "https://github.com/asanabrial/leteo/releases/download/v0.8.0/leteo-v0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "92594be0e034899ec15262599aabd5e43c7e699c5c5c5e3a34be7a23bbc45ea5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/asanabrial/leteo/releases/download/v0.8.0/leteo-v0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f1e665e700175834b6d6d67e83b77c2d9d3ea4b58dc68a46a8ee3b1dd7e55708"
    end
    on_intel do
      url "https://github.com/asanabrial/leteo/releases/download/v0.8.0/leteo-v0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a91ca1fa02a0ad02300284f078bcd40af328624ceed9b3aedf56e083b3f13fdb"
    end
  end

  # The archive holds a directory named after the release, so the binary is one
  # level down rather than at the root.
  def install
    bin.install Dir["leteo-v#{version}-*/leteo"].first => "leteo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/leteo --version")
    # A store of its own under the test's sandbox, never the caller's: the
    # database path is explicit precisely so this cannot touch ~/.leteo.
    system bin/"leteo", "stats", "--database", testpath/"test.db"
  end
end

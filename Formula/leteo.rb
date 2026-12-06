# The formula pours the release binary rather than building it.
#
# Homebrew prefers a source build and this is the documented exception: a
# prebuilt archive with a checksum, which is what the release workflow already
# publishes for five targets. Building from source here would mean a Rust
# toolchain and several minutes on a machine that has neither reason.
class Leteo < Formula
  desc "Local-first persistent memory for AI coding agents"
  homepage "https://github.com/asanabrial/leteo"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/asanabrial/leteo/releases/download/v0.6.1/leteo-v0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "b173890f781cda769ed3e1221434a10fc8ab1fb0ced0d46e8972b379b54d14ab"
    end
    on_intel do
      url "https://github.com/asanabrial/leteo/releases/download/v0.6.1/leteo-v0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "0b8f1bd9153e955c9d64fb41d07f57924e975f59237341b8c306320f54bbf8c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/asanabrial/leteo/releases/download/v0.6.1/leteo-v0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7b89ac07bb4411b2d40d852d82d94079934119d0e8194f23ef2108198b29174f"
    end
    on_intel do
      url "https://github.com/asanabrial/leteo/releases/download/v0.6.1/leteo-v0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dea7344bac0af07fb89ebbbb2e19ce969c278a8b76c2ab94acdef52a75b4d59b"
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

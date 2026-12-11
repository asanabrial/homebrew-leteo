# The formula pours the release binary rather than building it.
#
# Homebrew prefers a source build and this is the documented exception: a
# prebuilt archive with a checksum, which is what the release workflow already
# publishes for five targets. Building from source here would mean a Rust
# toolchain and several minutes on a machine that has neither reason.
class Leteo < Formula
  desc "Local-first persistent memory for AI coding agents"
  homepage "https://github.com/asanabrial/leteo"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/asanabrial/leteo/releases/download/v0.7.0/leteo-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "ec3f103f51e8e98e41d092a526a146e7fce4df6328c7df0b1298dde652aeb9d1"
    end
    on_intel do
      url "https://github.com/asanabrial/leteo/releases/download/v0.7.0/leteo-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "1a4644858e00b929ae730ba09c7a7a1fff1665c977df47f8a665c36011236795"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/asanabrial/leteo/releases/download/v0.7.0/leteo-v0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "de163836a1f30fe291dcfbba4ea8dcd7abb0fe0fb7e09c76bc11e6141c18e741"
    end
    on_intel do
      url "https://github.com/asanabrial/leteo/releases/download/v0.7.0/leteo-v0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e53992f45b603cfee5841185d0562a6a2c1e748fe1440a328c9852f9ab7340d9"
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

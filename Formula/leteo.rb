# The formula pours the release binary rather than building it.
#
# Homebrew prefers a source build and this is the documented exception: a
# prebuilt archive with a checksum, which is what the release workflow already
# publishes for five targets. Building from source here would mean a Rust
# toolchain and several minutes on a machine that has neither reason.
class Leteo < Formula
  desc "Local-first persistent memory for AI coding agents"
  homepage "https://github.com/asanabrial/leteo"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/asanabrial/leteo/releases/download/v0.6.0/leteo-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "da4eb921e1b84987f55d7d7dce4b5a2df808f3310200f6c885a5e6e103d6dce9"
    end
    on_intel do
      url "https://github.com/asanabrial/leteo/releases/download/v0.6.0/leteo-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "bf2e506e1b078313ca761cb3b0d5bfa3ff77f98059833ef1fbf22c6345f10c26"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/asanabrial/leteo/releases/download/v0.6.0/leteo-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b4662ba580e16ca6fafae484bbdeedb3de8bcf20d58cd6fb30e377b33d4560c4"
    end
    on_intel do
      url "https://github.com/asanabrial/leteo/releases/download/v0.6.0/leteo-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "68bb20a88b108a08b7a17859a3e1ff7cb01dbb098c7922067267dfaf589179b3"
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

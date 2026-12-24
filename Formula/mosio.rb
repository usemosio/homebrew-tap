# Rendered by scripts/homebrew-formula.sh from packaging/homebrew/mosio.rb.tmpl (usemosio/mosio) and pushed to
# usemosio/homebrew-tap as Formula/mosio.rb on each stable release. Do not edit it by hand in the tap.
class Mosio < Formula
  desc "Programmatic video engine for AI agents: HTML scenes in, deterministic MP4 out"
  homepage "https://mosio.me"
  version "0.1.5"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/usemosio/mosio/releases/download/v#{version}/mosio-darwin-arm64.tar.gz"
      sha256 "7d6ece6789ba78135c04098a098b7778ae88db1f4be9e0d35b866f8ca3e09952"
    end
    on_intel do
      url "https://github.com/usemosio/mosio/releases/download/v#{version}/mosio-darwin-x64.tar.gz"
      sha256 "559267f128c8ea5760f7be1380ebef9e45884550accfc706b6fb81d015272c62"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/usemosio/mosio/releases/download/v#{version}/mosio-linux-x64.tar.gz"
      sha256 "351a0d97719f21a4ac6ea7793a931e1051132ab49d0ab47fc5b3d0f43437f1e7"
    end
  end

  def install
    # The archive is the whole kit (bin/, toolchain.lock.json, skills, primitives, the built Studio): mosio finds its lock
    # and kit next to its executable, so everything goes under libexec and only the commands are linked into the PATH.
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/mosio"
    bin.install_symlink libexec/"bin/mosio-agent" if (libexec/"bin/mosio-agent").exist?
  end

  def caveats
    <<~EOS
      Chromium and FFmpeg are not part of this formula. Download them once (about 200 MB, SHA-256 checked) into
      ~/.local/share/mosio/home (or $MOSIO_HOME):
        mosio setup
      The first command that renders does this by itself. `mosio doctor` reports anything missing.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mosio --version")
  end
end

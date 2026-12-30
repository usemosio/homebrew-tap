# Rendered by scripts/homebrew-formula.sh from packaging/homebrew/mosio.rb.tmpl (usemosio/mosio) and pushed to
# usemosio/homebrew-tap as Formula/mosio.rb on each stable release. Do not edit it by hand in the tap.
class Mosio < Formula
  desc "Programmatic video engine for AI agents: HTML scenes in, deterministic MP4 out"
  homepage "https://mosio.me"
  version "0.1.7"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/usemosio/mosio/releases/download/v#{version}/mosio-darwin-arm64.tar.gz"
      sha256 "0196f615c30a2c049b657f4a408a498093a8e0f8bf5f734aa0a51ab5d6da8a89"
    end
    on_intel do
      url "https://github.com/usemosio/mosio/releases/download/v#{version}/mosio-darwin-x64.tar.gz"
      sha256 "8c49f711ea688a14286c1638c6f2c53853bd5ac73cd8fd7a92548e90d3f5684e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/usemosio/mosio/releases/download/v#{version}/mosio-linux-x64.tar.gz"
      sha256 "e922e714945ee1420522d3c42e3816ff60814e5c8e49e5a9b39adce2cf7e8f74"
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

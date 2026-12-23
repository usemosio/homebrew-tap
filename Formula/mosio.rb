# Rendered by scripts/homebrew-formula.sh from packaging/homebrew/mosio.rb.tmpl (usemosio/mosio) and pushed to
# usemosio/homebrew-tap as Formula/mosio.rb on each stable release. Do not edit it by hand in the tap.
class Mosio < Formula
  desc "Programmatic video engine for AI agents: HTML scenes in, deterministic MP4 out"
  homepage "https://mosio.me"
  version "0.1.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/usemosio/mosio/releases/download/v#{version}/mosio-darwin-arm64.tar.gz"
      sha256 "b064b69e1d6151b9ffee10f34f802a6f45277ed4a4d9a6983b88ef68fcf0621c"
    end
    on_intel do
      url "https://github.com/usemosio/mosio/releases/download/v#{version}/mosio-darwin-x64.tar.gz"
      sha256 "3b9896674ccc1d2f6c8708f59e6e939433525f1d2848b98b89c6811bff1e4f0d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/usemosio/mosio/releases/download/v#{version}/mosio-linux-x64.tar.gz"
      sha256 "dc48717d3f8ba7ad571cf3bf97fb3ffd9dc6ea06079f4d63b266572765bc2042"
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

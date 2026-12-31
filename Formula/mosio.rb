# Rendered by scripts/homebrew-formula.sh from packaging/homebrew/mosio.rb.tmpl (usemosio/mosio) and pushed to
# usemosio/homebrew-tap as Formula/mosio.rb on each stable release. Do not edit it by hand in the tap.
class Mosio < Formula
  desc "Programmatic video engine for AI agents: HTML scenes in, deterministic MP4 out"
  homepage "https://mosio.me"
  version "0.2.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/usemosio/mosio/releases/download/v#{version}/mosio-darwin-arm64.tar.gz"
      sha256 "9be971409a195ac33f9bc788bf91112059287e0fe1b4cf63a6224eac63256483"
    end
    on_intel do
      url "https://github.com/usemosio/mosio/releases/download/v#{version}/mosio-darwin-x64.tar.gz"
      sha256 "b7b980e88a3e73bb31991c4720deed389f0b4dd870b1465747c8667b9652ba5c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/usemosio/mosio/releases/download/v#{version}/mosio-linux-x64.tar.gz"
      sha256 "a00747105fc498d2475e7c0bd1e4036e3126b9b39c558e107cd32a9fb2d47611"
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

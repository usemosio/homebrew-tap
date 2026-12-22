# Rendered by scripts/homebrew-formula.sh from packaging/homebrew/mosio.rb.tmpl (usemosio/mosio) and pushed to
# usemosio/homebrew-tap as Formula/mosio.rb on each stable release. Do not edit it by hand in the tap.
class Mosio < Formula
  desc "Programmatic video engine for AI agents: HTML scenes in, deterministic MP4 out"
  homepage "https://mosio.me"
  version "0.1.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/usemosio/mosio/releases/download/v#{version}/mosio-darwin-arm64.tar.gz"
      sha256 "d22f9c63b309dc006a89f3d2c7d850914653b9a932b325c95c2beed8dc6c4254"
    end
    on_intel do
      url "https://github.com/usemosio/mosio/releases/download/v#{version}/mosio-darwin-x64.tar.gz"
      sha256 "ff61ba6aa435867b56edf4d429d557d611a5c264fc99dfd3209b7be440eb531b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/usemosio/mosio/releases/download/v#{version}/mosio-linux-x64.tar.gz"
      sha256 "ee89e2f1e8727b3d4861ed5d0f16fd227b7cd6f3255f9111b064681d1d1dc14c"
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

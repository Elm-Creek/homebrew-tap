class Wheelhouse < Formula
  desc "See and run coding agents across your machines"
  homepage "https://www.getwheelhouse.ai/"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Elm-Creek/wheelhouse/releases/download/v0.1.0/wheelhouse-aarch64-apple-darwin.tar.gz"
      sha256 "301e14480bd5cd573c1e19ed04ba20cfa6f3c52be7f87d68a40f211afb98f1e6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Elm-Creek/wheelhouse/releases/download/v0.1.0/wheelhouse-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "18cdd2daca464c30c12647c9fd6ff772e3df627fc8a81f19a457f2a10c6f06ad"
    end
    on_arm do
      url "https://github.com/Elm-Creek/wheelhouse/releases/download/v0.1.0/wheelhouse-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b15eb696dbb0066c0c043be8a3f151939f61b48cb8477c71dcbeb76dc4811c08"
    end
  end

  def install
    odie "Wheelhouse has no ready-built release for Intel Macs; build it from source." if OS.mac? && Hardware::CPU.intel?
    bin.install "wheelhouse", "wh", "wheelhoused"
  end

  def caveats
    <<~EOS
      Start the daemon, now and at every login:
        wheelhouse install
      Then check this machine and start or join a fleet:
        wheelhouse setup
      After `brew upgrade wheelhouse`, run `wheelhouse install` again to restart the daemon on the new version.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wheelhouse --version")
  end
end

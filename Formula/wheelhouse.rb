class Wheelhouse < Formula
  desc "See and run coding agents across your machines"
  homepage "https://www.getwheelhouse.ai/"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Elm-Creek/wheelhouse/releases/download/v0.1.1/wheelhouse-aarch64-apple-darwin.tar.gz"
      sha256 "69e5224d21f9cefde356884f43ea80b4943fd0901ced586c9852b1a4dfe8eb89"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Elm-Creek/wheelhouse/releases/download/v0.1.1/wheelhouse-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1a5c8f95e3014971387381e6dd6e4a428a7b890a847670051f7d2bda8333d1cc"
    end
    on_arm do
      url "https://github.com/Elm-Creek/wheelhouse/releases/download/v0.1.1/wheelhouse-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9109d2aa9b4c082f172ee5a64a13135ffa4dc30e082b403600499e61833d0325"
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

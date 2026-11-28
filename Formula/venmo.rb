class Venmo < Formula
  desc "Unofficial Venmo command-line client"
  homepage "https://github.com/jeph/venmo"
  version "0.0.27"
  license "MIT"

  on_macos do
    depends_on macos: :sonoma

    on_arm do
      url "https://github.com/jeph/venmo/releases/download/v#{version}/venmo-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "9a607967c45dd8eae233f59e90c6186802d66428fab54b2e27014e4f2020e988"
    end

    on_intel do
      url "https://github.com/jeph/venmo/releases/download/v#{version}/venmo-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "98be2087f8cc3942025ce77e4f7aa317b757e89ca87f0e798ac90982f2e4aa9a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jeph/venmo/releases/download/v#{version}/venmo-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "af15e0704acd62ff3d9b49dcff34d6f2948f3b79d33c390cb2593856febe8faf"
    end

    on_intel do
      url "https://github.com/jeph/venmo/releases/download/v#{version}/venmo-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f7f5533cae211f01dbf7c795df1d7be177ca7a9dda032d4260fbf5c79ec255fc"
    end
  end

  def install
    bin.install "venmo"
  end

  test do
    assert_equal "venmo #{version}", shell_output("#{bin}/venmo --version").strip
  end
end

class Venmo < Formula
  desc "Unofficial Venmo command-line client"
  homepage "https://github.com/jeph/venmo"
  version "0.0.31"
  license "MIT"

  on_macos do
    depends_on macos: :sonoma

    on_arm do
      url "https://github.com/jeph/venmo/releases/download/v#{version}/venmo-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "2f8b290c8dbdb4c94150a52ee21bea694d32e38dc8a117854ffcdd9372bf6f4a"
    end

    on_intel do
      url "https://github.com/jeph/venmo/releases/download/v#{version}/venmo-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "b4f2a56ac9dabc933d07b5f5e21777a1c770063a992dceaac09b29b7a1dabdde"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jeph/venmo/releases/download/v#{version}/venmo-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1e9fceeacd6b38bad35042ef0ade2fff84fbe9ff30f19399ab36a574f474530e"
    end

    on_intel do
      url "https://github.com/jeph/venmo/releases/download/v#{version}/venmo-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0e2df6a94acfc9f25737d6bc26410cca20ac91c626a7da2c32de251eeec40991"
    end
  end

  def install
    bin.install "venmo"
  end

  test do
    assert_equal "venmo #{version}", shell_output("#{bin}/venmo --version").strip
  end
end

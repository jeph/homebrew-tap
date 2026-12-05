class Venmo < Formula
  desc "Unofficial Venmo command-line client"
  homepage "https://github.com/jeph/venmo"
  version "0.0.28"
  license "MIT"

  on_macos do
    depends_on macos: :sonoma

    on_arm do
      url "https://github.com/jeph/venmo/releases/download/v#{version}/venmo-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "e59159ac6ac0cc8d2881ece1b6660a165c7ca34fbe146aa0826777fbe659742f"
    end

    on_intel do
      url "https://github.com/jeph/venmo/releases/download/v#{version}/venmo-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "6dd8e5ce440d4424ca827cc974142f6696bb87aaa7d482c6d236fa5cadf667b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jeph/venmo/releases/download/v#{version}/venmo-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2d7b3d6121eb94416be4030a86e62f4fb419f074a15e6720ffdd58c58602b859"
    end

    on_intel do
      url "https://github.com/jeph/venmo/releases/download/v#{version}/venmo-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a6e881052c8aeb0f1a5dbbee4546d9c80775898044246605e300e23ad53a2a0b"
    end
  end

  def install
    bin.install "venmo"
  end

  test do
    assert_equal "venmo #{version}", shell_output("#{bin}/venmo --version").strip
  end
end

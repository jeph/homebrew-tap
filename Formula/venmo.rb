class Venmo < Formula
  desc "Unofficial Venmo command-line client"
  homepage "https://github.com/jeph/venmo"
  version "0.0.29"
  license "MIT"

  on_macos do
    depends_on macos: :sonoma

    on_arm do
      url "https://github.com/jeph/venmo/releases/download/v#{version}/venmo-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "b36845f0316d6804b2f0d77cd1258de2bd98a949fc1ce2c6cca2eb7e250f35a4"
    end

    on_intel do
      url "https://github.com/jeph/venmo/releases/download/v#{version}/venmo-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "1426ddcb5aec596fb2d1ea39974d2d5819caf442a9fad582823a66b71206f1c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jeph/venmo/releases/download/v#{version}/venmo-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2433257aa612af0db1c963dbf5ec1bfebac24c409f1df91ed1603b8cdf7347fe"
    end

    on_intel do
      url "https://github.com/jeph/venmo/releases/download/v#{version}/venmo-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "17b93fd1696007b017ed657d620f16c404ec82e4f3a99348f54c9c5fff4e27d3"
    end
  end

  def install
    bin.install "venmo"
  end

  test do
    assert_equal "venmo #{version}", shell_output("#{bin}/venmo --version").strip
  end
end

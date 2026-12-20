class Venmo < Formula
  desc "Unofficial Venmo command-line client"
  homepage "https://github.com/jeph/venmo"
  version "0.0.30"
  license "MIT"

  on_macos do
    depends_on macos: :sonoma

    on_arm do
      url "https://github.com/jeph/venmo/releases/download/v#{version}/venmo-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "6ad305a14294e12c8c03ce78683a8dac138b492d1df34a52b36ba74803bc9117"
    end

    on_intel do
      url "https://github.com/jeph/venmo/releases/download/v#{version}/venmo-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "170bc7c0d1abfc3184b8455386d62c849bd503ea5324dce47c70a1e1d65e5f91"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jeph/venmo/releases/download/v#{version}/venmo-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a0f6c1369e502d0880a9fb304d56b04726a4a2632b577db518066ccc5335ada5"
    end

    on_intel do
      url "https://github.com/jeph/venmo/releases/download/v#{version}/venmo-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9ebd520c9c62d6955bb45596250f68ec53727f1a8b5510b62624b9c495e74051"
    end
  end

  def install
    bin.install "venmo"
  end

  test do
    assert_equal "venmo #{version}", shell_output("#{bin}/venmo --version").strip
  end
end

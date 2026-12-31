cask "apollo" do
  version "0.1.85"
  sha256 "aa7aee35090b1b72a8316ee822b41302086af11ade7a234b144074751e40559a"

  url "https://github.com/jeph/apollo/releases/download/v#{version}/apollo-v#{version}-macos-arm64.dmg"
  name "Apollo"
  desc "Encrypted chat client for Hermes Agent"
  homepage "https://github.com/jeph/apollo"

  auto_updates true
  depends_on macos: :golden_gate

  app "Apollo.app"

  uninstall quit: "io.jeph.apollo"

  zap trash: "~/Library/Containers/io.jeph.apollo"
end

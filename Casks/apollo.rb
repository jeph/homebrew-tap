cask "apollo" do
  version "0.1.86"
  sha256 "58ea1529aa84d544c2c38cb9bfe6180021523bbd526bfd0bf2ec65bc1a530270"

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
